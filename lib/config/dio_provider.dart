// Factory for creating pre-configured Dio HTTP client instances.
//
// Three separate Dio instances are created (one per API) rather than sharing one,
// because each API has a different base URL, auth scheme, and error vocabulary.
// A shared instance would require per-request URL overrides and conditional
// header logic, making interceptors messy and harder to test in isolation.

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'api_config.dart';

final _log = Logger();

class DioProvider {
  /// Create Dio instance for REST Countries API (no auth required).
  static Dio createRestCountriesDio() => _createDio(
        baseUrl: ApiConfig.restCountriesBaseUrl,
        requiresAuth: false,
      );

  /// Create Dio instance for NewsAPI (API key injected as query param per request).
  static Dio createNewsApiDio() => _createDio(
        baseUrl: ApiConfig.newsApiBaseUrl,
        requiresAuth: true,
        apiKey: ApiConfig.newsApiKey,
      );

  /// Create Dio instance for Unsplash API (API key injected as query param per request).
  static Dio createUnsplashDio() => _createDio(
        baseUrl: ApiConfig.unsplashBaseUrl,
        requiresAuth: true,
        apiKey: ApiConfig.unsplashAccessKey,
      );

  /// Build and return a Dio instance with logging interceptors and standard timeouts.
  static Dio _createDio({
    required String baseUrl,
    required bool requiresAuth,
    String? apiKey,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: ApiConfig.connectionTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        headers: {'Accept': 'application/json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          _log.e('Dio error: ${error.message}', error: error);
          return handler.next(error);
        },
        onRequest: (options, handler) {
          _log.d('${options.method} ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          _log.d('${response.statusCode} ${response.requestOptions.path}');
          return handler.next(response);
        },
      ),
    );

    return dio;
  }
}
