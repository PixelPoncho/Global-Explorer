// Stateless HTTP wrapper for the REST Countries v3.1 API.
// Returns typed RestCountriesDto objects with cache, retry, and error-mapping logic

import 'package:dio/dio.dart';
import 'package:global_explorer/models/dtos/rest_countries_dto.dart';

/// Stateless HTTP wrapper for the REST Countries v3.1 API.
/// Each method makes one Dio call, parses the response into DTOs, and returns.
/// DioException propagates unchanged so CountryRepository can apply retry logic.
class CountriesApiService {
  final Dio _dio;

  CountriesApiService(this._dio);

  /// Fetch all ~250 countries from /all using a 10-field request.
  /// Borders, timezones, and gini are absent from this endpoint.
  /// use [fetchCountryByCode] to get the full record for a single country.
  Future<List<RestCountriesDto>> fetchAllCountries() async {
    final response = await _dio.get(
      '/all',
      queryParameters: {
        'fields':
            'cca2,name,flag,region,subregion,population,area,capital,currencies,languages',
      },
    );
    return (response.data as List)
        .whereType<Map<String, dynamic>>()
        .map(RestCountriesDto.fromJson)
        .where((dto) => (dto.cca2?.isNotEmpty ?? false) && dto.commonName != 'Unknown')
        .toList();
  }

  /// Fetch the full country record from /alpha/{code} (no field limit).
  /// Accepts both cca2 (2-letter) and cca3 (3-letter) codes, cca3 is needed,
  /// because the borders array from /all uses cca3 rather than cca2.
  /// Returns null if the country is not found (404).
  Future<RestCountriesDto?> fetchCountryByCode(String code) async {
    try {
      final response = await _dio.get('/alpha/${code.toUpperCase()}');
      final data = response.data;
      final json = data is List
          ? (data.first as Map<String, dynamic>)
          : data as Map<String, dynamic>;
      return RestCountriesDto.fromJson(json);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }
}
