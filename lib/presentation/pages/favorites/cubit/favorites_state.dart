// State definitions for FavoriteCubit.
//
// FavoritesLoaded carries both the raw DB list (favorites) and the currently
// displayed subset (displayed) after search/filter. Keeping both lets the cubit
// re-apply filters cheaply when the DB stream emits a new snapshot, without
// losing the active search/region selection.

part of 'favorites_cubit.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();
}

class FavoritesInitial extends FavoritesState {
  /// No fields — this state carries no data.
  @override
  List<Object> get props => [];
}

class FavoritesLoading extends FavoritesState {
  /// No fields — loading state has no additional data.
  @override
  List<Object> get props => [];
}

class FavoritesLoaded extends FavoritesState {
  final List<Country> favorites;
  final List<Country> displayed;
  final String query;
  final String? selectedRegion;
  final String? sortOrder;

  const FavoritesLoaded({
    required this.favorites,
    required this.displayed,
    this.query = '',
    this.selectedRegion,
    this.sortOrder,
  });

  /// Return a new FavoritesLoaded; pass clearRegion/clearSort: true to reset those fields to null.
  FavoritesLoaded copyWith({
    List<Country>? favorites,
    List<Country>? displayed,
    String? query,
    String? selectedRegion,
    bool clearRegion = false,
    String? sortOrder,
    bool clearSort = false,
  }) {
    return FavoritesLoaded(
      favorites: favorites ?? this.favorites,
      displayed: displayed ?? this.displayed,
      query: query ?? this.query,
      selectedRegion: clearRegion ? null : (selectedRegion ?? this.selectedRegion),
      sortOrder: clearSort ? null : (sortOrder ?? this.sortOrder),
    );
  }

  /// All five fields included so any filter or sort change triggers a rebuild.
  @override
  List<Object?> get props => [favorites, displayed, query, selectedRegion, sortOrder];
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  /// Includes message so distinct errors produce distinct states and trigger rebuilds.
  @override
  List<Object> get props => [message];
}
