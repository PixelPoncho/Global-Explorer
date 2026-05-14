// State management for the country detail page with parallel data fetching + reactive
// favourite status.
//
// Four data sources (full country details, news, photos, isFavorite) are fetched
// in parallel with Future.wait. Each future has an independent .catchError() so a
// news or photo failure doesn't block the country data from rendering. The full
// country detail (borders, timezones, gini) comes from /alpha/{code} because the
// /all list endpoint caps at 10 fields and omits those.
//
// After the initial load, a Drift stream (watchFavoriteStatus) keeps isFavorite
// live, then tapping the heart from another screen updates this page automatically.
// The cubit is instantiated fresh per navigation (BlocProvider create:) so each
// country page starts with clean state and is disposed on pop.

import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/data/repositories/news_repository.dart';
import 'package:global_explorer/data/repositories/photo_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/models/news.dart';
import 'package:global_explorer/models/photo.dart';

part 'country_detail_state.dart';

class CountryDetailCubit extends Cubit<CountryDetailState> {
  final CountryRepository _countryRepository;
  final NewsRepository _newsRepository;
  final PhotoRepository _photoRepository;
  final FavoritesRepository _favoritesRepository;
  StreamSubscription<bool>? _favoriteSubscription;

  CountryDetailCubit({
    required CountryRepository countryRepository,
    required NewsRepository newsRepository,
    required PhotoRepository photoRepository,
    required FavoritesRepository favoritesRepository,
  })  : _countryRepository = countryRepository,
        _newsRepository = newsRepository,
        _photoRepository = photoRepository,
        _favoritesRepository = favoritesRepository,
        super(CountryDetailInitial());

  /// Load all data for the detail page in parallel, then subscribe to favorite status.
  ///
  /// Future.wait runs four fetches concurrently to minimise total wait time:
  ///   [0] Full country record from /alpha/{code}
  ///         The /all list endpoint caps at 10 fields, so borders, timezones,
  ///         and gini are only available from this per-country endpoint.
  ///         Falls back to the Country object received from navigation if this
  ///         call fails (the user still sees the basic info from the list).
  ///   [1] News headlines via getNewsForCountry()
  ///         Tries /top-headlines first, falls back to /everything internally.
  ///   [2] Photos from Unsplash /search/photos (cached 30 days).
  ///   [3] Current favorite status from the local DB (fast SELECT, no network).
  ///
  /// Each future has its own .catchError so one failed source does not block the
  /// others. The detail page is fully usable with only country data; photos and
  /// news are progressive enhancements rendered only when present.
  ///
  /// After the load, a Drift stream (_favoriteSubscription) watches this country's
  /// row in FavoriteCountries. If the user navigates back to the list and taps
  /// the heart there, the stream fires and the AppBar heart updates in real time
  /// without any cross-cubit event or manual refresh.
  Future<void> loadCountryDetail(Country country) async {
    emit(CountryDetailLoading());
    try {
      final results = await Future.wait([
        _countryRepository
            .fetchCountryDetails(country.code)
            .catchError((_) => null),
        _newsRepository
            .getNewsForCountry(
              countryCode: country.code.toLowerCase(),
              countryName: country.name,
            )
            .catchError((_) => <NewsArticle>[]),
        _photoRepository
            .searchPhotos(query: country.name)
            .catchError((_) => <Photo>[]),
        _favoritesRepository.isFavorite(country.code),
      ]);

      final fullCountry = (results[0] as Country?) ?? country;

      _favoriteSubscription?.cancel();
      _favoriteSubscription = _favoritesRepository
          .watchFavoriteStatus(fullCountry.code)
          .listen((isFav) {
        final current = state;
        if (current is CountryDetailLoaded) {
          emit(current.copyWith(isFavorite: isFav));
        }
      });

      emit(CountryDetailLoaded(
        country: fullCountry,
        news: results[1] as List<NewsArticle>,
        photos: results[2] as List<Photo>,
        isFavorite: results[3] as bool,
      ));
    } catch (e) {
      emit(CountryDetailError(e.toString()));
    }
  }

  /// Add or remove this country from favorites; no-ops if not in the loaded state.
  Future<void> toggleFavorite() async {
    final current = state;
    if (current is! CountryDetailLoaded) return;
    try {
      if (current.isFavorite) {
        await _favoritesRepository.removeFromFavorites(current.country.code);
      } else {
        await _favoritesRepository.addToFavorites(
            current.country.code, current.country);
      }
    } catch (e) {
      emit(CountryDetailError(e.toString()));
    }
  }

  /// Cancel the favorite-status stream subscription before the cubit is disposed.
  @override
  Future<void> close() {
    _favoriteSubscription?.cancel();
    return super.close();
  }
}
