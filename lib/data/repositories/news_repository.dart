// Repository for regional news — NewsAPI with a 24-hour Drift cache.
//
// Cache TTL is 24 hours because news becomes stale quickly, but re-fetching on
// every detail-page open would burn through the 500 req/day free tier rapidly.
// /top-headlines is used for per-country feeds (country code filter supported);
// /everything is used for keyword search (sortBy supported there, not on headlines).

import 'package:drift/drift.dart';
import 'package:global_explorer/data/database/app_database.dart';
import 'package:global_explorer/data/datasources/remote/news_api_service.dart';
import 'package:global_explorer/models/dtos/news_dto.dart';
import 'package:global_explorer/models/news.dart';
import 'package:global_explorer/config/api_config.dart';
import 'package:dio/dio.dart';

class NewsRepository {
  final NewsApiService _apiService;
  final AppDatabase _database;

  NewsRepository({required NewsApiService apiService, required AppDatabase database})
      : _apiService = apiService,
        _database = database;

  /// Fetch top headlines for [countryCode] from /top-headlines; returns cached result if fresh.
  Future<List<NewsArticle>> getHeadlinesByCountry({
    required String countryCode,
    bool useCache = true,
  }) async {
    try {
      if (countryCode.isEmpty) return [];

      if (useCache) {
        final cached = await _getCachedNewsByCountry(countryCode);
        if (cached.isNotEmpty) return cached;
      }

      final dtos = await _apiService.fetchHeadlinesByCountry(countryCode);
      final articles = dtos.map(_articleDtoToNews).toList();
      await _cacheNews(countryCode, articles);
      return articles;
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw Exception('Failed to fetch headlines: ${e.toString()}');
    }
  }

  /// Fetch news for a country using a two-endpoint fallback strategy.
  ///
  /// Step 1 — Try /top-headlines?country={code}
  ///   Fast and editorially curated, but NewsAPI's free tier only supports ~54
  ///   country codes (mostly Western Europe, North America, and a few others).
  ///   Unsupported codes return an empty list rather than an error, so we treat
  ///   an empty result as a signal to try the next endpoint.
  ///
  /// Step 2 — Fall back to /everything?q={countryName}
  ///   Accepts any keyword, so it covers all 250+ countries. Results are
  ///   keyword-matched articles rather than curated headlines, but are generally
  ///   relevant. This endpoint also supports sortBy (publishedAt) which
  ///   /top-headlines does not, giving more useful ordering for broad results.
  ///
  /// The cubit calls this single method and is unaware of which path executed.
  /// Both endpoints share the same cache layer, so a repeat visit returns cached
  /// results regardless of which path populated the cache on the first visit.
  Future<List<NewsArticle>> getNewsForCountry({
    required String countryCode,
    required String countryName,
  }) async {
    final headlines = await getHeadlinesByCountry(countryCode: countryCode)
        .catchError((_) => <NewsArticle>[]);
    if (headlines.isNotEmpty) return headlines;
    return searchNews(query: countryName);
  }

  /// Search /everything by keyword; caches results keyed by query string.
  Future<List<NewsArticle>> searchNews({
    required String query,
    String? countryCode,
    int pageSize = 20,
    bool useCache = true,
  }) async {
    try {
      if (query.trim().isEmpty) return [];

      final cacheKey = countryCode != null ? '$query-$countryCode' : query;

      if (useCache) {
        final cached = await _getCachedNewsByQuery(cacheKey);
        if (cached.isNotEmpty) return cached;
      }

      // Include country code as an AND clause when provided — improves relevance.
      final searchQuery = (countryCode != null && countryCode.isNotEmpty)
          ? '$query AND country:$countryCode'
          : query;

      // NewsAPI enforces a max of 100 results per page.
      final limitedPageSize = pageSize > 100 ? 100 : (pageSize < 1 ? 1 : pageSize);

      final dtos = await _apiService.searchEverything(
        searchQuery,
        pageSize: limitedPageSize,
      );
      final articles = dtos.map(_articleDtoToNews).toList();
      await _cacheNews(cacheKey, articles);
      return articles;
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw Exception('Failed to search news: ${e.toString()}');
    }
  }

  /// Return fresh cached articles keyed by country code, or an empty list on any error.
  Future<List<NewsArticle>> _getCachedNewsByCountry(String countryCode) async {
    try {
      final rows = await _database.getNewsByCountry(countryCode);
      return rows.map(_cachedNewsToNews).toList();
    } catch (e) {
      return [];
    }
  }

  /// Return fresh cached articles keyed by search query, or an empty list on any error.
  Future<List<NewsArticle>> _getCachedNewsByQuery(String query) async {
    try {
      final rows = await _database.getNewsByQuery(query);
      return rows.map(_cachedNewsToNews).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _cacheNews(String key, List<NewsArticle> articles) async {
    try {
      final now = DateTime.now();
      final expiresAt = now.add(ApiConfig.newsCacheDuration);

      for (final article in articles) {
        final base = CachedNewsArticlesCompanion(
          articleId: Value(_hashUrl(article.url)),
          title: Value(article.title),
          description: Value(article.description ?? ''),
          content: Value(article.content ?? ''),
          imageUrl: Value(article.imageUrl ?? ''),
          sourceUrl: Value(article.url),
          sourceName: Value(article.source),
          author: Value(article.author ?? ''),
          publishedAt: Value(article.publishedAt),
          countryCode: const Value(''),
          searchQuery: const Value(''),
          cachedAt: Value(now),
          expiresAt: Value(expiresAt),
        );

        // Heuristic: ISO 3166-1 alpha-2 codes are exactly 2 characters.
        final updated = key.length == 2
            ? base.copyWith(countryCode: Value(key))
            : base.copyWith(searchQuery: Value(key));

        await _database.cacheNews(updated);
      }

      await _database.clearExpiredNews();
    } catch (_) {
      // Caching errors are non-fatal; the next request will just re-fetch.
    }
  }

  // ── Mapping helpers ──────────────────────────────────────────────────────────

  /// Map a NewsArticleDto from the service layer to the domain NewsArticle model.
  NewsArticle _articleDtoToNews(NewsArticleDto dto) => NewsArticle(
        id: _hashUrl(dto.url),
        title: dto.title.isNotEmpty ? dto.title : 'Untitled',
        description: dto.description,
        content: dto.content,
        url: dto.url,
        imageUrl: dto.urlToImage,
        source: dto.source?.name ?? 'Unknown',
        author: dto.author,
        publishedAt: _parseDateTime(dto.publishedAt),
      );

  /// Map a Drift CachedNews row to the domain NewsArticle model.
  NewsArticle _cachedNewsToNews(CachedNews cached) {
    return NewsArticle(
      id: cached.articleId,
      title: cached.title,
      description: cached.description.isEmpty ? null : cached.description,
      content: cached.content.isEmpty ? null : cached.content,
      url: cached.sourceUrl,
      imageUrl: cached.imageUrl.isEmpty ? null : cached.imageUrl,
      source: cached.sourceName,
      author: cached.author.isEmpty ? null : cached.author,
      publishedAt: cached.publishedAt,
    );
  }

  /// Parse an ISO 8601 string from NewsAPI, defaulting to now on failure or null input.
  DateTime _parseDateTime(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return DateTime.now();
    try {
      return DateTime.parse(dateTimeString);
    } catch (_) {
      return DateTime.now();
    }
  }

  // URL hash used as article ID since NewsAPI provides no stable unique key.
  String _hashUrl(String url) => url.hashCode.toString();

  /// Map a DioException to a user-facing Exception with a descriptive message.
  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception(ApiErrors.timeoutError);

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 429) {
          // NewsAPI free tier: 500 requests/day.
          return Exception('${ApiErrors.rateLimitError} (NewsAPI: 500 requests/day)');
        } else if (statusCode == 401) {
          return Exception('Invalid NewsAPI key. Please check ApiConfig.newsApiKey');
        } else if (statusCode == 426) {
          return Exception('NewsAPI plan upgrade required.');
        } else if (statusCode == 404) {
          return Exception(ApiErrors.notFoundError);
        } else {
          return Exception('${ApiErrors.serverError}: $statusCode');
        }

      case DioExceptionType.unknown:
        return Exception(ApiErrors.connectionError);

      default:
        return Exception(ApiErrors.connectionError);
    }
  }
}
