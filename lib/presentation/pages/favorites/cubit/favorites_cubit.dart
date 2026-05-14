// State management for the Favorites tab — reactive subscription to local DB
// with local search, region filter, and sort layered on top.
//
// The Drift stream (watchFavorites) feeds _allFavorites. Every search/filter/sort
// operation works on that in-memory list so the DB is never re-queried. When the
// stream emits a new snapshot (e.g. a country was un-favorited from the detail
// page), _emitFiltered() re-applies the active query/region so the displayed list
// stays consistent.

import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/models/country.dart';

part 'favorites_state.dart';

class FavoriteCubit extends Cubit<FavoritesState> {
  final FavoritesRepository _favoritesRepository;
  StreamSubscription<List<Country>>? _subscription;

  List<Country> _allFavorites = [];
  String _query = '';
  String? _selectedRegion;
  String _sortOrder = 'name_asc';

  FavoriteCubit({required FavoritesRepository favoritesRepository})
      : _favoritesRepository = favoritesRepository,
        super(FavoritesInitial());

  // Subscribe to the Drift favorites stream and drive UI updates on every table change.
  //
  // Called once from FavoritesPage.initState. The subscription lives for the cubit's
  // lifetime and is cancelled in close(). When the DB emits a new snapshot from
  // any screen in the app, _allFavorites is replaced and _emitFiltered() re-applies
  // the current query/region/sort so the displayed list stays consistent.
  //
  // Using a stream (vs polling or a one-shot Future) means the Favorites tab
  // rebuilds immediately when the user adds or removes a favorite from the
  // detail page, with no manual refresh or cross-cubit message.
  void watchFavorites() {
    emit(FavoritesLoading());
    _subscription?.cancel();
    _subscription = _favoritesRepository.watchFavorites().listen(
      (favorites) {
        _allFavorites = favorites;
        _emitFiltered();
      },
      onError: (e) => emit(FavoritesError(e.toString())),
    );
  }

  /// Filter the in-memory list by name substring; clears any active region filter.
  void searchFavorites(String query) {
    _query = query;
    _selectedRegion = null;
    _emitFiltered();
  }

  /// Filter the in-memory list to a single region; clears any active text search.
  void filterByRegion(String region) {
    _selectedRegion = region;
    _query = '';
    _emitFiltered();
  }

  /// Reset both text search and region filter to show the full favorites list.
  void clearSearch() {
    _query = '';
    _selectedRegion = null;
    _emitFiltered();
  }

  /// Sort the displayed list alphabetically by country name.
  void sortByName({bool ascending = true}) {
    _sortOrder = ascending ? 'name_asc' : 'name_desc';
    _emitFiltered();
  }

  /// Sort the displayed list by population (descending by default).
  void sortByPopulation({bool ascending = false}) {
    _sortOrder = ascending ? 'population_asc' : 'population';
    _emitFiltered();
  }

  // Toggle by checking the live DB state rather than the cubit's current state.
  //
  // On rapid double-taps, the Drift stream might not have re-emitted yet, so
  // reading _allFavorites could give a stale answer. isFavorite() hits the DB
  // directly and is always authoritative. The DB write triggers the Drift stream
  // which then calls _emitFiltered(), driving the UI update automatically.
  Future<void> toggleFavorite(Country country) async {
    try {
      final isFav = await _favoritesRepository.isFavorite(country.code);
      if (isFav) {
        await _favoritesRepository.removeFromFavorites(country.code);
      } else {
        await _favoritesRepository.addToFavorites(country.code, country);
      }
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  // Re-apply all active filters and sort order to _allFavorites, then emit.
  //
  // This is the single emit point for FavoritesLoaded — every public mutating
  // method (searchFavorites, filterByRegion, sortByName, etc.) updates one field
  // and then calls here, keeping all filter/sort logic in one place rather than
  // scattered. The Drift stream callback also calls here after updating _allFavorites,
  // so DB-driven changes (add/remove from another screen) re-apply the active filter
  // automatically without losing the user's current search or region selection.
  void _emitFiltered() {
    var result = List<Country>.from(_allFavorites);

    if (_selectedRegion != null) {
      result = result
          .where((c) =>
              c.region.toLowerCase() == _selectedRegion!.toLowerCase())
          .toList();
    }

    if (_query.isNotEmpty) {
      final q = _query.toLowerCase();
      result = result.where((c) => c.name.toLowerCase().contains(q)).toList();
    }

    switch (_sortOrder) {
      case 'name_asc':
        result.sort((a, b) => a.name.compareTo(b.name));
      case 'name_desc':
        result.sort((a, b) => b.name.compareTo(a.name));
      case 'population':
        result.sort((a, b) => b.population.compareTo(a.population));
      case 'population_asc':
        result.sort((a, b) => a.population.compareTo(b.population));
    }

    emit(FavoritesLoaded(
      favorites: _allFavorites,
      displayed: result,
      query: _query,
      selectedRegion: _selectedRegion,
      sortOrder: _sortOrder,
    ));
  }

  /// Cancel the Drift stream subscription before the cubit is disposed.
  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
