// Stateless HTTP wrapper for the Unsplash API.
// Returns typed UnsplashPhoto objects with cache, retry, and error-mapping logic

import 'package:dio/dio.dart';
import 'package:global_explorer/config/api_config.dart';
import 'package:global_explorer/models/dtos/unsplash_dto.dart';

/// Stateless HTTP wrapper for the Unsplash API.
/// Each method makes one Dio call, parses the response into DTOs, and returns.
/// DioException propagates unchanged so PhotoRepository can apply error-mapping.
class UnsplashApiService {
  final Dio _dio;

  static const String _accessKey = ApiConfig.unsplashAccessKey;
  static const int _defaultPerPage = ApiConfig.photosPerCountryLimit;

  UnsplashApiService(this._dio);

  /// Search /search/photos by [query]; returns parsed photo DTOs ordered by popularity.
  Future<List<UnsplashPhoto>> searchPhotos(
    String query, {
    int page = 1,
    int? perPage,
  }) async {
    final response = await _dio.get(
      '/search/photos',
      queryParameters: {
        'query': query,
        'page': page,
        'per_page': perPage ?? _defaultPerPage,
        'client_id': _accessKey,
        'order_by': 'popular',
      },
    );
    return UnsplashSearchResponse.fromJson(
      response.data as Map<String, dynamic>,
    ).results;
  }

  /// Fetch random photos matching [query] from /photos/random.
  /// Clamps [count] to [1, 30] as the Unsplash API maximum.
  /// The response is either a JSON array (count > 1) or a single object (count = 1);
  /// both shapes are normalised to a list.
  Future<List<UnsplashPhoto>> getRandomPhotos(String query, {int count = 5}) async {
    final clamped = count > 30 ? 30 : (count < 1 ? 1 : count);
    final response = await _dio.get(
      '/photos/random',
      queryParameters: {
        'query': query,
        'count': clamped,
        'client_id': _accessKey,
      },
    );
    final data = response.data;
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().map(UnsplashPhoto.fromJson).toList();
    } else if (data is Map<String, dynamic>) {
      return [UnsplashPhoto.fromJson(data)];
    }
    return [];
  }

  /// Fetch full metadata for a single photo by Unsplash [photoId] from /photos/{id}.
  Future<UnsplashPhoto> getPhotoById(String photoId) async {
    final response = await _dio.get(
      '/photos/$photoId',
      queryParameters: {'client_id': _accessKey},
    );
    return UnsplashPhoto.fromJson(response.data as Map<String, dynamic>);
  }
}
