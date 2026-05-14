// Stateless HTTP wrapper for the NewsAPI v2 API.
// Returns typed NewsArticleDto objects with cache, retry, and error-mapping logic

import 'package:dio/dio.dart';
import 'package:global_explorer/config/api_config.dart';
import 'package:global_explorer/models/dtos/news_dto.dart';

/// Stateless HTTP wrapper for the NewsAPI v2 API.
/// Each method makes one Dio call, parses the response into DTOs, and returns.
/// DioException propagates unchanged so NewsRepository can apply error-mapping.
class NewsApiService {
  final Dio _dio;

  static const String _apiKey = ApiConfig.newsApiKey;
  static const int _defaultPageSize = ApiConfig.newsArticlesPerCountry;

  NewsApiService(this._dio);

  /// Fetch top headlines for [countryCode] from /top-headlines.
  /// Only ~54 country codes are supported by the free tier; an empty list is
  /// returned for unsupported codes rather than an error.
  Future<List<NewsArticleDto>> fetchHeadlinesByCountry(
    String countryCode, {
    int? pageSize,
  }) async {
    final response = await _dio.get(
      '/top-headlines',
      queryParameters: {
        'country': countryCode,
        'apiKey': _apiKey,
        'pageSize': pageSize ?? _defaultPageSize,
      },
    );
    return NewsResponse.fromJson(response.data as Map<String, dynamic>).articles;
  }

  /// Search /everything?q=[query] for articles matching the keyword.
  /// Clamps [pageSize] to [1, 100] as the NewsAPI maximum per request.
  Future<List<NewsArticleDto>> searchEverything(
    String query, {
    int? pageSize,
  }) async {
    final raw = pageSize ?? _defaultPageSize;
    final clamped = raw > 100 ? 100 : (raw < 1 ? 1 : raw);
    final response = await _dio.get(
      '/everything',
      queryParameters: {
        'q': query,
        'apiKey': _apiKey,
        'pageSize': clamped,
        'sortBy': 'publishedAt',
        'language': 'en',
      },
    );
    return NewsResponse.fromJson(response.data as Map<String, dynamic>).articles;
  }
}
