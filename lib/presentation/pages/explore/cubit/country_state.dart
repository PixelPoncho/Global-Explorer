// State definitions for CountryCubit.
//
// All states extend Equatable so BlocBuilder skips rebuilds when the emitted
// state is structurally identical to the previous one. CountrySuccess carries
// both the filtered list and the full totalCount so the UI can show "X of Y"
// without re-querying. 
//
// lastUpdated is excluded from props intentionally, as a timestamp change alone
// should not trigger a rebuild.

part of 'country_cubit.dart';

abstract class CountryState extends Equatable {
  const CountryState();

  /// Base props: subclasses override to include their own fields.
  @override
  List<Object?> get props => [];
}

class CountryInitial extends CountryState {
  const CountryInitial();
}

class CountryLoading extends CountryState {
  final String loadingType;
  const CountryLoading({this.loadingType = 'initial'});

  /// Includes loadingType so shimmer vs inline spinner can be selected by the UI.
  @override
  List<Object?> get props => [loadingType];
}

class CountryEmpty extends CountryState {
  final String query;
  final String? suggestion;
  const CountryEmpty({required this.query, this.suggestion});

  /// Includes query so the "No results for X" message stays specific in the UI.
  @override
  List<Object?> get props => [query, suggestion];
}

class CountrySuccess extends CountryState {
  final List<Country> countries;
  final int totalCount;
  final int filteredCount;
  final String query;
  final String? selectedRegion;
  final bool isSearching;
  final bool isFirstLoad;
  final DateTime lastUpdated;
  final String? sortOrder;

  const CountrySuccess({
    required this.countries,
    required this.totalCount,
    required this.filteredCount,
    required this.query,
    this.selectedRegion,
    required this.isSearching,
    this.isFirstLoad = false,
    required this.lastUpdated,
    this.sortOrder,
  });

  /// Return a new CountrySuccess; pass clearSort: true to reset sortOrder to null.
  CountrySuccess copyWith({
    List<Country>? countries,
    int? totalCount,
    int? filteredCount,
    String? query,
    String? selectedRegion,
    bool? isSearching,
    bool? isFirstLoad,
    DateTime? lastUpdated,
    String? sortOrder,
    bool clearSort = false,
  }) {
    return CountrySuccess(
      countries: countries ?? this.countries,
      totalCount: totalCount ?? this.totalCount,
      filteredCount: filteredCount ?? this.filteredCount,
      query: query ?? this.query,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      isSearching: isSearching ?? this.isSearching,
      isFirstLoad: isFirstLoad ?? this.isFirstLoad,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      sortOrder: clearSort ? null : (sortOrder ?? this.sortOrder),
    );
  }

  /// lastUpdated intentionally excluded — a timestamp change alone should not rebuild the UI.
  @override
  List<Object?> get props => [
        countries,
        totalCount,
        filteredCount,
        query,
        selectedRegion,
        isSearching,
        isFirstLoad,
        sortOrder,
      ];
}

class CountryError extends CountryState {
  final String message;
  final String? code;
  final String? stackTrace;

  const CountryError({
    required this.message,
    this.code,
    this.stackTrace,
  });

  /// Includes code so the UI can show context-specific suggestions (e.g. "check your connection").
  @override
  List<Object?> get props => [message, code];
}
