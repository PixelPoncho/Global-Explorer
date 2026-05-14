// State management for the Explore tab — country list, search, and region filter.
//
// Cubit was chosen over BLoC here because the explore page has a simple linear
// state flow: one user action produces one state emission with no complex event
// interdependencies. _allCountries is cached in memory after the first load so
// search and filter operations are local-only (no extra network calls). Search is
// debounced 500 ms in the cubit rather than the UI so the delay is testable and
// the TextField stays stateless.

import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:logger/logger.dart';

part 'country_state.dart';

final _log = Logger();

/// State machine for the Explore tab.
///
/// State transitions:
///
///   CountryInitial
///     └─ loadCountries() →
///   CountryLoading
///     ├─ success → CountrySuccess  (countries list + sort/filter context)
///     └─ failure → CountryError    (message, error code, retry available)
///
///   CountrySuccess
///     ├─ searchCountries(q)    → CountryLoading → CountrySuccess | CountryEmpty
///     ├─ filterByRegion(r)     → CountryLoading → CountrySuccess | CountryEmpty
///     ├─ clearSearch()         → CountrySuccess (full list restored, no network call)
///     └─ sortByName/Population → CountrySuccess (same countries, re-ordered in place)
///
/// Key design: _allCountries is populated once on the first successful load
/// and never re-fetched unless retryLoad() is called. Search, filter, and
/// sort all operate on this local copy so subsequent user actions are instant
/// with zero DB or network overhead.
class CountryCubit extends Cubit<CountryState> {
  final CountryRepository _repository;

  Timer? _searchDebounceTimer;
  static const Duration _debounceDelay = Duration(milliseconds: 500);

  // In-memory snapshot of all countries — populated on first load, reused by
  // every subsequent search/filter/sort to avoid redundant repository calls.
  List<Country> _allCountries = [];
  String _currentQuery = '';
  String? _selectedRegion;

  CountryCubit({required CountryRepository countryRepository})
      : _repository = countryRepository,
        super(const CountryInitial());

  /// Kick off the initial country load; called once from ExplorePage.initState.
  ///
  /// The repository serves from the 1-hour SQLite cache on repeat opens so this
  /// is near-instant after the first install. If the cache is empty and the network
  /// is also unavailable, CountryError is emitted and the UI shows a retry button.
  ///
  /// On success, _allCountries is populated so all subsequent search/filter/sort
  /// operations run locally without touching the network or database again.
  Future<void> loadCountries() async {
    try {
      emit(const CountryLoading(loadingType: 'initial'));

      final countries = await _repository.getAllCountries();
      countries.sort((a, b) => a.name.compareTo(b.name));

      _allCountries = countries;
      _currentQuery = '';
      _selectedRegion = null;

      emit(CountrySuccess(
        countries: countries,
        totalCount: countries.length,
        filteredCount: countries.length,
        query: '',
        selectedRegion: null,
        isSearching: false,
        isFirstLoad: true,
        lastUpdated: DateTime.now(),
        sortOrder: 'name_asc',
      ));

      _log.d('Loaded ${countries.length} countries');
    } on CountryRepositoryException catch (e) {
      emit(CountryError(message: e.message, code: e.code, stackTrace: e.toString()));
      _log.e('Error loading countries: $e');
    } catch (e) {
      emit(CountryError(message: 'Failed to load countries', code: 'unknown_error', stackTrace: e.toString()));
      _log.e('Unexpected error: $e');
    }
  }

  /// Search countries by name with a 500 ms debounce to prevent excess calls.
  ///
  /// Debounce behaviour — without it, typing "Brazil" fires 6 separate searches:
  ///   "B" → "Br" → "Bra" → "Braz" → "Brazi" → "Brazil"
  ///
  /// With 500 ms debounce:
  ///   Each keystroke cancels the previous timer and starts a new one.
  ///   Only when the user stops typing for 500 ms does the search actually
  ///   execute — in practice almost always a single call per word typed.
  ///
  /// Why debounce in the cubit rather than the TextField widget:
  ///   - The delay is covered by unit tests (no UI interaction required).
  ///   - The TextField's onChanged callback stays a simple one-line passthrough.
  ///   - Debounce logic is co-located with the state it protects, not split
  ///     between a widget and a business logic class.
  ///
  /// Empty query short-circuits immediately (no debounce, no loading state) and
  /// restores the full country list to prevent a visible flicker on clear.
  Future<void> searchCountries(String query) async {
    try {
      _searchDebounceTimer?.cancel();

      if (query.trim().isEmpty) {
        _currentQuery = '';
        if (_allCountries.isNotEmpty) {
          emit(CountrySuccess(
            countries: _allCountries,
            totalCount: _allCountries.length,
            filteredCount: _allCountries.length,
            query: '',
            selectedRegion: _selectedRegion,
            isSearching: false,
            lastUpdated: DateTime.now(),
          ));
        }
        return;
      }

      // Start the debounce timer — cancelled and restarted on every keystroke.
      _searchDebounceTimer = Timer(_debounceDelay, () async {
        try {
          _currentQuery = query;
          emit(const CountryLoading(loadingType: 'search'));

          final results = await _repository.searchCountries(query: query);

          if (results.isEmpty) {
            emit(CountryEmpty(
              query: query,
              suggestion: 'Try searching for "Australia" or browse by region',
            ));
          } else {
            emit(CountrySuccess(
              countries: results,
              totalCount: _allCountries.length,
              filteredCount: results.length,
              query: query,
              selectedRegion: _selectedRegion,
              isSearching: true,
              lastUpdated: DateTime.now(),
            ));
          }

          _log.d('Found ${results.length} countries matching "$query"');
        } on CountryRepositoryException catch (e) {
          emit(CountryError(message: e.message, code: e.code, stackTrace: e.toString()));
        } catch (e) {
          emit(CountryError(message: 'Search failed', code: 'search_error', stackTrace: e.toString()));
        }
      });
    } catch (e) {
      _log.e('Error setting up search: $e');
    }
  }

  /// Filter the visible list to one continent/region, operating entirely in memory.
  ///
  /// Region strings must match the REST Countries API exactly:
  ///   Africa, Americas, Antarctic, Asia, Europe, Oceania
  ///
  /// Because _allCountries already holds all 250 countries, this is a simple O(n)
  /// scan with no network or DB round-trip. _selectedRegion is stored on the cubit
  /// so clearSearch() knows to reset it and so CountrySuccess can carry the active
  /// region in its state for the UI to reflect.
  Future<void> filterByRegion(String region) async {
    try {
      emit(const CountryLoading(loadingType: 'filter'));
      _selectedRegion = region;

      final filtered = _allCountries
          .where((c) => c.region.toLowerCase() == region.toLowerCase())
          .toList();

      if (filtered.isEmpty) {
        emit(CountryEmpty(query: '', suggestion: 'No countries found in $region'));
      } else {
        emit(CountrySuccess(
          countries: filtered,
          totalCount: _allCountries.length,
          filteredCount: filtered.length,
          query: _currentQuery,
          selectedRegion: region,
          isSearching: _currentQuery.isNotEmpty,
          lastUpdated: DateTime.now(),
          sortOrder: 'name_asc',
        ));
      }

      _log.d('Filtered to region: $region (${filtered.length} countries)');
    } catch (e) {
      emit(CountryError(message: 'Filter failed', code: 'filter_error', stackTrace: e.toString()));
    }
  }

  /// Reset all active filters and restore the full country list from _allCountries.
  ///
  /// No network or DB call is made — _allCountries is already in memory.
  /// Also cancels any pending debounce timer to prevent a stale search from
  /// firing after the clear action is visible in the UI.
  Future<void> clearSearch() async {
    try {
      _currentQuery = '';
      _selectedRegion = null;
      _searchDebounceTimer?.cancel();

      if (_allCountries.isNotEmpty) {
        emit(CountrySuccess(
          countries: _allCountries,
          totalCount: _allCountries.length,
          filteredCount: _allCountries.length,
          query: '',
          selectedRegion: null,
          isSearching: false,
          lastUpdated: DateTime.now(),
          sortOrder: 'name_asc',
        ));
      }
    } catch (e) {
      _log.w('Error clearing search: $e');
    }
  }

  /// Force-refresh from the API (bypasses the 1-hour cache), then reload.
  ///
  /// Called when the user taps "Try again" from CountryError state. Passing
  /// forceRefresh: true to the repository skips the cache check but still falls
  /// back to stale cache if the network is unavailable, so the user receives
  /// data rather than being stuck in an error loop.
  Future<void> retryLoad() async {
    try {
      emit(const CountryLoading(loadingType: 'retry'));

      final countries = await _repository.getAllCountries(forceRefresh: true);
      countries.sort((a, b) => a.name.compareTo(b.name));

      _allCountries = countries;
      _currentQuery = '';
      _selectedRegion = null;

      emit(CountrySuccess(
        countries: countries,
        totalCount: countries.length,
        filteredCount: countries.length,
        query: '',
        selectedRegion: null,
        isSearching: false,
        lastUpdated: DateTime.now(),
        sortOrder: 'name_asc',
      ));

      _log.d('Retry successful');
    } on CountryRepositoryException catch (e) {
      emit(CountryError(message: e.message, code: e.code, stackTrace: e.toString()));
    } catch (e) {
      emit(CountryError(message: 'Retry failed', code: 'retry_error', stackTrace: e.toString()));
    }
  }

  /// Sort the currently displayed list by population without re-fetching from the repo.
  ///
  /// Operates on CountrySuccess.countries directly (a copy, not _allCountries) so
  /// the sort applies to the currently filtered subset. Ascending defaults to false
  /// (largest first) because that is the more common population sort use case.
  Future<void> sortByPopulation({bool ascending = false}) async {
    try {
      if (state is! CountrySuccess) return;
      final currentState = state as CountrySuccess;
      final sorted = List<Country>.from(currentState.countries)
        ..sort((a, b) => ascending
            ? a.population.compareTo(b.population)
            : b.population.compareTo(a.population));
      emit(currentState.copyWith(
        countries: sorted,
        sortOrder: ascending ? 'population_asc' : 'population',
      ));
    } catch (e) {
      _log.w('Error sorting: $e');
    }
  }

  /// Sort the currently displayed list by name without re-fetching from the repo.
  Future<void> sortByName({bool ascending = true}) async {
    try {
      if (state is! CountrySuccess) return;
      final currentState = state as CountrySuccess;
      final sorted = List<Country>.from(currentState.countries)
        ..sort((a, b) => ascending
            ? a.name.compareTo(b.name)
            : b.name.compareTo(a.name));
      emit(currentState.copyWith(
        countries: sorted,
        sortOrder: ascending ? 'name_asc' : 'name_desc',
      ));
    } catch (e) {
      _log.w('Error sorting: $e');
    }
  }

  @override
  Future<void> close() {
    // Cancel any pending debounce timer to avoid calling emit() after close.
    _searchDebounceTimer?.cancel();
    return super.close();
  }

  // ── Convenience accessors ────────────────────────────────────────────────────
  // Used by tests and occasionally by widgets that need to read state synchronously.

  List<Country> getCountries() {
    if (state is CountrySuccess) return (state as CountrySuccess).countries;
    return [];
  }

  bool isSearching() {
    if (state is CountrySuccess) return (state as CountrySuccess).isSearching;
    return false;
  }

  String getQuery() => _currentQuery;
  String? getRegion() => _selectedRegion;
}
