// Repository for all country data: REST Countries API + local SQLite cache.
//
// Offline-first strategy in getAllCountries():
//   1. Fresh cache (< 1 h old)  → return immediately, no network call.
//   2. Cache stale or missing   → fetch from API, write cache, return result.
//   3. Network/API failure      → fall back to stale cache if any rows exist,
//                                  otherwise propagate the exception.
// forceRefresh skips step 1 but still falls back to stale cache on failure.
//
// The REST Countries /all endpoint enforces a 10-field maximum, so fields like
// borders, timezones, and gini are absent from the list response. fetchCountryDetails()
// delegates to CountriesApiService.fetchCountryByCode() (no field limit) to retrieve
// the full record on demand from the detail page.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:global_explorer/data/database/app_database.dart';
import 'package:global_explorer/data/datasources/remote/countries_api_service.dart';
import 'package:global_explorer/models/dtos/rest_countries_dto.dart';
import 'package:global_explorer/models/country.dart';
import 'package:logger/logger.dart';

final _log = Logger();

class CountryRepository {
  final CountriesApiService _apiService;
  final AppDatabase _database;

  static const int _maxRetries = 3;
  static const Duration _retryDelay = Duration(seconds: 1);
  static const Duration _cacheTtl = Duration(hours: 1);

  CountryRepository({
    required CountriesApiService apiService,
    required AppDatabase database,
  })  : _apiService = apiService,
        _database = database;

  /// Fetch all ~250 countries using an offline-first three-tier cache strategy.
  ///
  /// Tier 1 — Fresh SQLite cache (age < 1 hour):
  ///   Returned immediately without any network call. This is the common case
  ///   for returning users within the same day. forceRefresh skips this tier.
  ///
  /// Tier 2 — REST Countries API (/all endpoint):
  ///   Called when the cache is absent, stale, or forceRefresh is true. On
  ///   success the cache is atomically replaced (delete-all + batch-insert in
  ///   one transaction) so readers never see a partial write.
  ///
  /// Tier 3 — Stale SQLite cache (any age):
  ///   Used as an offline fallback if Tier 2 fails for any reason (i.e. no internet,
  ///   server error, timeout). The user gets last-known data rather than an error.
  ///   If the stale cache is also empty, the typed exception propagates to
  ///   CountryCubit which emits CountryError and shows the retry button.
  ///
  /// After loading, _syncFavoritesStatus() cross-references with FavoriteCountries
  /// to set isFavorite on each Country so heart icons are correct without an
  /// extra query per card.
  Future<List<Country>> getAllCountries({bool forceRefresh = false}) async {
    // Serve from fresh cache if available and not forcing a refresh.
    if (!forceRefresh) {
      final fresh = await _getCachedCountries(freshOnly: true);
      if (fresh.isNotEmpty) {
        _log.d('Serving ${fresh.length} countries from cache');
        return _syncFavoritesStatus(fresh);
      }
    }

    try {
      final dtos = await _retryableRequest(
        () => _apiService.fetchAllCountries(),
        maxRetries: _maxRetries,
      );

      if (dtos.isEmpty) {
        throw CountryRepositoryException(
          'No valid countries found in response',
          code: 'parse_error_no_countries',
        );
      }

      final countries = dtos.map(_dtoToCountry).toList();
      await _writeCountryCache(countries);
      return _syncFavoritesStatus(countries);
    } on CountryRepositoryException {
      // Before re-throwing, try stale cache as offline fallback.
      final stale = await _getCachedCountries(freshOnly: false);
      if (stale.isNotEmpty) {
        _log.w('Network error — serving ${stale.length} countries from stale cache');
        return _syncFavoritesStatus(stale);
      }
      rethrow;
    } on DioException catch (e) {
      final stale = await _getCachedCountries(freshOnly: false);
      if (stale.isNotEmpty) {
        _log.w('Network error — serving ${stale.length} countries from stale cache');
        return _syncFavoritesStatus(stale);
      }
      throw _handleDioException(e);
    } catch (e) {
      final stale = await _getCachedCountries(freshOnly: false);
      if (stale.isNotEmpty) {
        _log.w('Unexpected error — serving ${stale.length} countries from stale cache');
        return _syncFavoritesStatus(stale);
      }
      throw CountryRepositoryException(
        'Unexpected error fetching countries: $e',
        code: 'unexpected_error',
        originalError: e,
      );
    }
  }

  /// Search countries by name (case-insensitive, prefix-first ordering).
  Future<List<Country>> searchCountries({
    required String query,
    bool useCache = true,
  }) async {
    try {
      if (query.trim().isEmpty) {
        return getAllCountries(forceRefresh: !useCache);
      }

      final allCountries = await getAllCountries(forceRefresh: !useCache);
      final searchLower = query.trim().toLowerCase();
      final matches = <Country>[];
      final partialMatches = <Country>[];

      for (final country in allCountries) {
        final nameLower = country.name.toLowerCase();
        if (nameLower == searchLower) {
          matches.insert(0, country);
        } else if (nameLower.startsWith(searchLower)) {
          matches.add(country);
        } else if (nameLower.contains(searchLower)) {
          partialMatches.add(country);
        }
      }

      return [...matches, ...partialMatches];
    } on CountryRepositoryException {
      rethrow;
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw CountryRepositoryException(
        'Error searching countries: $e',
        code: 'search_error',
        originalError: e,
      );
    }
  }

  /// Look up a country by code. Checks the local cache first (cca2 match),
  /// then falls back to /alpha/{code} which accepts both cca2 and cca3 codes.
  /// Border arrays from the API use cca3, so the fallback is necessary.
  Future<Country?> getCountryByCode(String countryCode) async {
    try {
      if (countryCode.trim().isEmpty) return null;
      final allCountries = await getAllCountries();
      final match = allCountries
          .where((c) => c.code.toLowerCase() == countryCode.toLowerCase())
          .firstOrNull;
      if (match != null) {
        _log.d('Found country with code "$countryCode" in cache');
        return match;
      }
      // Cache only stores cca2; border codes are cca3 — hit the API directly.
      _log.d('Code "$countryCode" not in cache, fetching from /alpha');
      return fetchCountryDetails(countryCode);
    } catch (e) {
      throw CountryRepositoryException(
        'Error getting country by code: $e',
        code: 'get_country_error',
        originalError: e,
      );
    }
  }

  /// Fetch full country data from /alpha/{code} (includes borders, timezones, gini).
  /// Returns null on failure so callers can fall back to the list-endpoint data.
  Future<Country?> fetchCountryDetails(String code) async {
    try {
      if (code.trim().isEmpty) return null;
      final dto = await _apiService.fetchCountryByCode(code);
      return dto != null ? _dtoToCountry(dto) : null;
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      return null;
    }
  }

  // ── Private helpers ─────────────────────────────────────────────────────────

  /// Map a RestCountriesDto from the service layer to the domain Country model.
  Country _dtoToCountry(RestCountriesDto dto) => Country(
        code: dto.cca2?.toUpperCase() ?? '',
        name: dto.commonName,
        flagEmoji: dto.flagEmoji,
        region: dto.region ?? '',
        subregion: dto.subregion,
        population: dto.population ?? 0,
        area: dto.area,
        capital: dto.capital?.isNotEmpty == true ? dto.capital!.first : null,
        currencies: dto.currencies,
        languages: dto.languages,
        timezones: dto.timezones,
        gini: dto.gini,
        borders: dto.borders,
      );

  /// Read countries from the SQLite cache; returns [] on any DB error so callers can fall back.
  Future<List<Country>> _getCachedCountries({required bool freshOnly}) async {
    try {
      final rows = await _database.getCachedCountries(freshOnly: freshOnly);
      return rows.map(_rowToCountry).toList();
    } catch (e) {
      _log.w('Failed to read country cache', error: e);
      return [];
    }
  }

  /// Atomically replace the cached country list with a 1-hour TTL.
  Future<void> _writeCountryCache(List<Country> countries) async {
    try {
      final now = DateTime.now();
      final expires = now.add(_cacheTtl);
      final companions = countries.map((c) => CachedCountriesCompanion(
            countryCode: Value(c.code),
            name: Value(c.name),
            flagEmoji: Value(c.flagEmoji),
            region: Value(c.region),
            subregion: Value(c.subregion),
            population: Value(c.population),
            area: Value(c.area),
            capital: Value(c.capital),
            currenciesJson: Value(c.currencies != null ? jsonEncode(c.currencies) : null),
            languagesJson: Value(c.languages != null ? jsonEncode(c.languages) : null),
            timezonesJson: Value(c.timezones != null ? jsonEncode(c.timezones) : null),
            giniJson: Value(c.gini != null ? jsonEncode(c.gini) : null),
            bordersJson: Value(c.borders != null ? jsonEncode(c.borders) : null),
            cachedAt: Value(now),
            expiresAt: Value(expires),
          )).toList();
      await _database.replaceAllCachedCountries(companions);
      _log.d('Cached ${countries.length} countries (expires ${expires.toIso8601String()})');
    } catch (e) {
      _log.w('Failed to write country cache', error: e);
    }
  }

  /// Map a Drift CachedCountry row to the domain Country model, decoding JSON fields.
  Country _rowToCountry(CachedCountry row) => Country(
        code: row.countryCode,
        name: row.name,
        flagEmoji: row.flagEmoji,
        region: row.region,
        subregion: row.subregion,
        population: row.population,
        area: row.area,
        capital: row.capital,
        currencies: row.currenciesJson != null
            ? Map<String, dynamic>.from(jsonDecode(row.currenciesJson!) as Map)
            : null,
        languages: row.languagesJson != null
            ? Map<String, dynamic>.from(jsonDecode(row.languagesJson!) as Map)
            : null,
        timezones: row.timezonesJson != null
            ? List<String>.from(jsonDecode(row.timezonesJson!) as List)
            : null,
        gini: row.giniJson != null
            ? Map<String, dynamic>.from(jsonDecode(row.giniJson!) as Map)
            : null,
        borders: row.bordersJson != null
            ? List<String>.from(jsonDecode(row.bordersJson!) as List)
            : null,
      );

  /// Set isFavorite on each Country by cross-referencing the FavoriteCountries table.
  Future<List<Country>> _syncFavoritesStatus(List<Country> countries) async {
    try {
      final favorites = await _database.getAllFavorites();
      final favoritesCodes = favorites.map((f) => f.countryCode).toSet();
      return countries
          .map((c) => c.copyWith(isFavorite: favoritesCodes.contains(c.code)))
          .toList();
    } catch (e) {
      _log.w('Error syncing favorites', error: e);
      return countries;
    }
  }

  // Retry a network request up to maxRetries times with linear back-off.
  //
  // Back-off delay is _retryDelay × attempt (1 s, 2 s, 3 s by default) to
  // give the server time to recover from transient overload without hammering it.
  //
  // 4xx client errors are NOT retried, they indicate a permanent problem
  // (bad API key, endpoint removed, quota exceeded) that repeated calls won't fix.
  // Only 5xx server errors and network-level failures (DioExceptionType.unknown)
  // are worth retrying, which is what falls through to the delay + loop.
  Future<T> _retryableRequest<T>(
    Future<T> Function() request, {
    int maxRetries = 3,
  }) async {
    int attempt = 0;
    while (true) {
      try {
        return await request();
      } on DioException catch (e) {
        attempt++;
        final status = e.response?.statusCode;
        if (status != null && status >= 400 && status < 500) rethrow;
        if (attempt >= maxRetries) rethrow;
        final backoff = _retryDelay * attempt;
        _log.d('Retry attempt $attempt/$maxRetries after $backoff');
        await Future.delayed(backoff);
      }
    }
  }

  /// Map a DioException to a typed CountryRepositoryException with a user-facing message.
  CountryRepositoryException _handleDioException(DioException e) {
    final String message;
    final String code;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout. Check your internet connection.';
        code = 'connection_timeout';
      case DioExceptionType.receiveTimeout:
        message = 'Response timeout. Server took too long to respond.';
        code = 'receive_timeout';
      case DioExceptionType.badResponse:
        message = 'Server error: ${e.response?.statusCode}';
        code = 'bad_response_${e.response?.statusCode}';
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        code = 'request_cancelled';
      case DioExceptionType.unknown:
        message = 'Network error: ${e.message}';
        code = 'network_error';
      default:
        message = 'Unknown error: ${e.message}';
        code = 'unknown_error';
    }

    return CountryRepositoryException(message, code: code, originalError: e);
  }
}

class CountryRepositoryException implements Exception {
  final String message;
  final String code;
  final dynamic originalError;

  CountryRepositoryException(this.message, {required this.code, this.originalError});

  @override
  String toString() => 'CountryRepositoryException: [$code] $message';
}
