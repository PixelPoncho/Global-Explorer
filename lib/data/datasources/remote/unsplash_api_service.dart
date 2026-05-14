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

}
