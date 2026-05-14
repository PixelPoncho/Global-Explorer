// Repository for country photography — Unsplash API with a 30-day Drift cache.
//
// Cache TTL is 30 days because country landscapes rarely change and photos are
// expensive to re-fetch (large payloads + 50 req/hour Unsplash rate limit).
// Photos are stored by search query (country name), so the first visit caches
// all photos for that country and subsequent visits are fully offline.

import 'package:drift/drift.dart';
import 'package:global_explorer/data/database/app_database.dart';
import 'package:global_explorer/data/datasources/remote/unsplash_api_service.dart';
import 'package:global_explorer/models/dtos/unsplash_dto.dart';
import 'package:global_explorer/models/photo.dart';
import 'package:global_explorer/config/api_config.dart';
import 'package:dio/dio.dart';

class PhotoRepository {
  final UnsplashApiService _apiService;
  final AppDatabase _database;

  PhotoRepository({required UnsplashApiService apiService, required AppDatabase database})
      : _apiService = apiService,
        _database = database;

  /// Search /search/photos by query; returns cached result if fresh (30 days).
  Future<List<Photo>> searchPhotos({
    required String query,
    int page = 1,
    bool useCache = true,
  }) async {
    try {
      if (query.trim().isEmpty) return [];

      if (useCache) {
        final cached = await _getCachedPhotos(query);
        if (cached.isNotEmpty) return cached;
      }

      final dtos = await _apiService.searchPhotos(query, page: page);
      final photos = dtos.map(_photoDtoToPhoto).toList();
      await _cachePhotos(query, photos);
      return photos;
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw Exception('Failed to search photos: ${e.toString()}');
    }
  }

  /// Return fresh cached photos for [query], or an empty list on any DB error.
  Future<List<Photo>> _getCachedPhotos(String query) async {
    try {
      final rows = await _database.getPhotosByQuery(query);
      return rows.map(_cachedPhotoToPhoto).toList();
    } catch (_) {
      return [];
    }
  }

  /// Persist [photos] to SQLite with a 30-day TTL and purge any expired rows.
  Future<void> _cachePhotos(String query, List<Photo> photos) async {
    try {
      final now = DateTime.now();
      final expiresAt = now.add(ApiConfig.photoCacheDuration);

      for (final photo in photos) {
        await _database.cachePhoto(CachedPhotosCompanion(
          photoId: Value(photo.id),
          countryQuery: Value(query),
          photoUrl: Value(photo.url),
          thumbnailUrl: Value(photo.thumbnailUrl),
          photographerName: Value(photo.photographerName),
          photographerUrl: Value(photo.photographerUrl ?? ''),
          width: Value(photo.width),
          height: Value(photo.height),
          cachedAt: Value(now),
          expiresAt: Value(expiresAt),
        ));
      }

      await _database.clearExpiredPhotos();
    } catch (_) {
      // Caching errors are non-fatal; the next request will just re-fetch.
    }
  }

  // ── Mapping helpers ──────────────────────────────────────────────────────────

  /// Map an UnsplashPhoto DTO from the service layer to the domain Photo model.
  Photo _photoDtoToPhoto(UnsplashPhoto dto) => Photo(
        id: dto.id,
        url: dto.urls.regular.isNotEmpty ? dto.urls.regular : dto.urls.full,
        thumbnailUrl: dto.urls.thumb.isNotEmpty ? dto.urls.thumb : dto.urls.small,
        description: dto.description,
        width: dto.width,
        height: dto.height,
        photographerName: dto.user.name.isNotEmpty ? dto.user.name : 'Unknown',
        photographerUrl: dto.user.portfolioUrl,
        photographerProfileImage: dto.user.profileImage?['medium'],
        likes: dto.likes,
        color: dto.color,
      );

  /// Map a Drift CachedPhoto row to the domain Photo model (likes defaults to 0 — not stored).
  Photo _cachedPhotoToPhoto(CachedPhoto cached) {
    return Photo(
      id: cached.photoId,
      url: cached.photoUrl,
      thumbnailUrl: cached.thumbnailUrl,
      width: cached.width,
      height: cached.height,
      photographerName: cached.photographerName,
      // Empty string stored in DB means no URL was provided.
      photographerUrl: (cached.photographerUrl?.isEmpty ?? true) ? null : cached.photographerUrl,
      likes: 0,
    );
  }

  /// Map a DioException to a user-facing Exception with a descriptive message.
  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception(ApiErrors.timeoutError);

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 429) {
          // Unsplash free tier: 50 requests/hour.
          return Exception('${ApiErrors.rateLimitError} (Unsplash: 50 requests/hour)');
        } else if (statusCode == 401) {
          return Exception('Invalid Unsplash API key. Please check ApiConfig.unsplashAccessKey');
        } else if (statusCode == 403) {
          return Exception('Unsplash API access denied.');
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
