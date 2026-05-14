// Repository for user favorites — local Drift database only, no network calls.
//
// Favorites use Drift's watch() reactive streams rather than one-shot queries so
// that any add/remove automatically propagates to every listener (Favorites tab,
// detail-page heart button) without a manual refresh call. watchFavoriteStatus()
// provides a per-country stream used by CountryDetailCubit to keep the heart icon
// in sync even when the user toggles from a different screen.
//
// Complex fields (currencies, languages, timezones) are serialised as JSON strings
// because the FavoriteCountries table predates the CachedCountries table and uses
// a text-column approach rather than typed columns.

import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:global_explorer/data/database/app_database.dart';
import 'package:global_explorer/models/country.dart';
import 'package:logger/logger.dart';

final _log = Logger();

class FavoritesRepository {
  final AppDatabase _database;

  FavoritesRepository({required AppDatabase database}) : _database = database;

  /// Add a country to the user's favorites list.
  ///
  /// Idempotent — safe to call even if the country is already saved. We check
  /// explicitly rather than relying on DoUpdate (which would silently bump the
  /// updatedAt timestamp on every re-tap of the heart button, creating noise
  /// in the database that makes "when did I add this?" harder to determine).
  ///
  /// Data encoding decisions:
  ///   - currencies, languages → JSON-encoded Map<String, dynamic>
  ///   - timezones             → comma-joined string (not JSON)
  ///   - population, area      → toString() numeric string
  ///
  /// The JSON vs comma-join split for complex fields is a legacy of the
  /// FavoriteCountries table being created before the CachedCountries approach.
  /// See _encodeList/_encodeMap for the round-trip implementation.
  Future<void> addToFavorites(String countryCode, Country countryData) async {
    try {
      if (countryCode.trim().isEmpty) {
        throw FavoritesRepositoryException(
          'Country code cannot be empty',
          code: 'empty_country_code',
        );
      }

      // Check before insert to avoid bumping updatedAt on an already-saved entry.
      final existing = await _database.getFavoriteByCode(countryCode);
      if (existing != null) return;

      final now = DateTime.now();
      final favorite = FavoriteCountriesCompanion(
        countryCode: drift.Value(countryCode.toUpperCase()),
        countryName: drift.Value(countryData.name),
        flagEmoji: drift.Value(countryData.flagEmoji),
        region: drift.Value(countryData.region),
        subregion: drift.Value(countryData.subregion),
        population: drift.Value(_encodeNumber(countryData.population)),
        area: drift.Value(_encodeNumber(countryData.area)),
        capital: drift.Value(countryData.capital),
        currencies: drift.Value(_encodeMap(countryData.currencies)),
        languages: drift.Value(_encodeMap(countryData.languages)),
        timezones: drift.Value(_encodeList(countryData.timezones)),
        addedAt: drift.Value(now),
        updatedAt: drift.Value(now),
      );

      await _database.addFavorite(favorite);
      _log.d('Added "$countryCode" to favorites');
    } on FavoritesRepositoryException {
      rethrow;
    } catch (e) {
      throw FavoritesRepositoryException(
        'Error adding to favorites: $e',
        code: 'add_error',
        originalError: e,
      );
    }
  }

  /// Remove a country from favorites; silent no-op if it was not present.
  ///
  /// Non-throwing by design — removing something that isn't there is not an
  /// error from the user's perspective, and an exception here would leave the
  /// heart icon in a stuck state if the DB was already out of sync.
  Future<void> removeFromFavorites(String countryCode) async {
    try {
      if (countryCode.trim().isEmpty) return;
      await _database.removeFavorite(countryCode.toUpperCase());
      _log.d('Removed "$countryCode" from favorites');
    } catch (e) {
      _log.w('Error removing from favorites: $e');
    }
  }

  /// Returns true if the given country code exists in the favorites table.
  ///
  /// Used as a one-shot check (e.g. during CountryDetailCubit.loadCountryDetail)
  /// rather than as a live source of truth. For live updates, use watchFavoriteStatus().
  Future<bool> isFavorite(String countryCode) async {
    try {
      if (countryCode.trim().isEmpty) return false;
      final favorite = await _database.getFavoriteByCode(countryCode.toUpperCase());
      return favorite != null;
    } catch (e) {
      _log.w('Error checking favorite status: $e');
      return false; // Assume not favorited on error — safer than locking the heart
    }
  }

  /// Stream the full favorites list (sorted A–Z) on every table change.
  ///
  /// How Drift streams work in this context:
  ///   AppDatabase.watchAllFavorites() places a live SQL query observer on the
  ///   FavoriteCountries table. Whenever any row is inserted, updated, or deleted —
  ///   from any screen in the app — Drift re-executes the query and pushes the new
  ///   result set into this stream.
  ///
  /// FavoriteCubit subscribes once (via watchFavorites()) when FavoritesPage opens
  /// and keeps the subscription for its lifetime. This means:
  ///   • Adding a favorite from ExplorePage → FavoritesPage list updates immediately.
  ///   • Removing from CountryDetailPage → FavoritesPage reflects it instantly.
  ///   No polling, no manual refresh, no cross-cubit messaging needed.
  Stream<List<Country>> watchFavorites() {
    try {
      return _database.watchAllFavorites().map((dbFavorites) {
        final countries = <Country>[];
        for (final dbFavorite in dbFavorites) {
          try {
            countries.add(_dbFavoriteToCountry(dbFavorite));
          } catch (e) {
            _log.w('Error converting favorite: $e');
          }
        }
        countries.sort((a, b) => a.name.compareTo(b.name));
        return countries;
      }).handleError((error) {
        _log.e('Favorites stream error: $error');
        return <Country>[];
      });
    } catch (e) {
      _log.e('Error watching favorites: $e');
      return const Stream.empty();
    }
  }

  /// Stream the favorite status (true/false) for a single country.
  ///
  /// Used by CountryDetailCubit so the heart icon in the AppBar stays correct
  /// even when the user toggles the favorite from the list while the detail page
  /// is on the navigation stack. Because this stream and watchFavorites() both
  /// observe the same Drift table, both update atomically on the same DB write
  /// with no extra round-trips or event bus needed.
  Stream<bool> watchFavoriteStatus(String countryCode) {
    try {
      if (countryCode.trim().isEmpty) return Stream.value(false);
      return _database
          .watchFavoriteByCode(countryCode.toUpperCase())
          .map((favorite) => favorite != null)
          .handleError((error) {
        _log.w('Error watching favorite status: $error');
        return false;
      });
    } catch (e) {
      _log.e('Error setting up favorite status watch: $e');
      return Stream.value(false);
    }
  }

  // ── Private helpers ──────────────────────────────────────────────────────────

  /// Convert a Drift DB row back into the domain Country model.
  ///
  /// isFavorite is hardcoded to true — any row in the FavoriteCountries table
  /// is by definition a favorite, so there is no need to query the DB again.
  Country _dbFavoriteToCountry(FavoriteCountry dbFavorite) {
    return Country(
      code: dbFavorite.countryCode,
      name: dbFavorite.countryName,
      flagEmoji: dbFavorite.flagEmoji,
      region: dbFavorite.region,
      subregion: dbFavorite.subregion,
      population: _decodeNumber(dbFavorite.population),
      area: dbFavorite.area != null ? double.tryParse(dbFavorite.area!) : null,
      capital: dbFavorite.capital,
      currencies: _decodeMap(dbFavorite.currencies),
      languages: _decodeMap(dbFavorite.languages),
      timezones: _decodeList(dbFavorite.timezones),
      isFavorite: true,
    );
  }

  /// Encode a Map to a JSON string for storage; returns '{}' on null/empty/error.
  String _encodeMap(Map<String, dynamic>? map) {
    if (map == null || map.isEmpty) return '{}';
    try {
      return jsonEncode(map);
    } catch (_) {
      return '{}';
    }
  }

  /// Decode a JSON string back to Map; returns null for empty or '{}' inputs.
  Map<String, dynamic>? _decodeMap(String encoded) {
    if (encoded.isEmpty || encoded == '{}') return null;
    try {
      return jsonDecode(encoded) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  // Timezones are stored as a comma-joined string (e.g. "UTC,UTC+01:00") rather
  // than JSON because this column was added before the app adopted JSON encoding
  // for list fields in CachedCountries. REST Countries timezone values like
  // "UTC+05:30" never contain commas, so this delimiter is safe.
  String _encodeList(List<String>? list) {
    if (list == null || list.isEmpty) return '';
    return list.join(',');
  }

  List<String>? _decodeList(String encoded) {
    if (encoded.isEmpty) return null;
    return encoded.split(',').where((s) => s.isNotEmpty).toList();
  }

  /// Encode numeric values as strings because the FavoriteCountries table uses
  /// TEXT columns for population and area (same legacy reason as _encodeList).
  String _encodeNumber(dynamic number) => number?.toString() ?? '0';

  int _decodeNumber(String encoded) {
    try {
      return int.parse(encoded);
    } catch (_) {
      return 0;
    }
  }
}

class FavoritesRepositoryException implements Exception {
  final String message;
  final String code;
  final dynamic originalError;

  FavoritesRepositoryException(this.message, {required this.code, this.originalError});

  @override
  String toString() => 'FavoritesRepositoryException: [$code] $message';
}
