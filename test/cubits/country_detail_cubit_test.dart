import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/data/repositories/news_repository.dart';
import 'package:global_explorer/data/repositories/photo_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/models/news.dart';
import 'package:global_explorer/models/photo.dart';
import 'package:global_explorer/presentation/pages/detail/cubit/country_detail_cubit.dart';

class MockCountryRepository extends Mock implements CountryRepository {}
class MockNewsRepository extends Mock implements NewsRepository {}
class MockPhotoRepository extends Mock implements PhotoRepository {}
class MockFavoritesRepository extends Mock implements FavoritesRepository {}

const _country = Country(
  code: 'AUS',
  name: 'Australia',
  flagEmoji: '🇦🇺',
  region: 'Oceania',
  population: 25000000,
);

final _article = NewsArticle(
  id: 'a1',
  title: 'Test Article',
  url: 'https://example.com',
  publishedAt: DateTime(2024),
  source: 'Test Source',
);

const _photo = Photo(
  id: 'p1',
  url: 'https://example.com/photo.jpg',
  thumbnailUrl: 'https://example.com/thumb.jpg',
  width: 800,
  height: 600,
  photographerName: 'Test Photographer',
  likes: 10,
);

void main() {
  late MockCountryRepository mockCountry;
  late MockNewsRepository mockNews;
  late MockPhotoRepository mockPhotos;
  late MockFavoritesRepository mockFavorites;

  setUpAll(() => registerFallbackValue(_country));

  setUp(() {
    mockCountry = MockCountryRepository();
    mockNews = MockNewsRepository();
    mockPhotos = MockPhotoRepository();
    mockFavorites = MockFavoritesRepository();
  });

  CountryDetailCubit build() => CountryDetailCubit(
        countryRepository: mockCountry,
        newsRepository: mockNews,
        photoRepository: mockPhotos,
        favoritesRepository: mockFavorites,
      );

  void stubSuccess({bool isFavorite = false}) {
    when(() => mockCountry.fetchCountryDetails(any()))
        .thenAnswer((_) async => null);
    when(() => mockNews.getNewsForCountry(
          countryCode: any(named: 'countryCode'),
          countryName: any(named: 'countryName'),
        )).thenAnswer((_) async => [_article]);
    when(() => mockPhotos.searchPhotos(query: any(named: 'query')))
        .thenAnswer((_) async => [_photo]);
    when(() => mockFavorites.isFavorite(any())).thenAnswer((_) async => isFavorite);
    when(() => mockFavorites.watchFavoriteStatus(any()))
        .thenAnswer((_) => const Stream.empty());
  }

  group('loadCountryDetail', () {
    blocTest<CountryDetailCubit, CountryDetailState>(
      'emits [Loading, Loaded] with news, photos, and favorite status',
      build: build,
      setUp: () => stubSuccess(),
      act: (c) => c.loadCountryDetail(_country),
      expect: () => [
        isA<CountryDetailLoading>(),
        isA<CountryDetailLoaded>()
            .having((s) => s.country, 'country', _country)
            .having((s) => s.news, 'news', [_article])
            .having((s) => s.photos, 'photos', [_photo])
            .having((s) => s.isFavorite, 'isFavorite', false),
      ],
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'reflects isFavorite = true when repository says so',
      build: build,
      setUp: () => stubSuccess(isFavorite: true),
      act: (c) => c.loadCountryDetail(_country),
      expect: () => [
        isA<CountryDetailLoading>(),
        isA<CountryDetailLoaded>()
            .having((s) => s.isFavorite, 'isFavorite', true),
      ],
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'emits [Loading, Loaded] with empty news when news fetch throws',
      build: build,
      setUp: () {
        when(() => mockCountry.fetchCountryDetails(any()))
            .thenAnswer((_) async => null);
        when(() => mockNews.getNewsForCountry(
              countryCode: any(named: 'countryCode'),
              countryName: any(named: 'countryName'),
            )).thenAnswer((_) => Future.error(Exception('API error')));
        when(() => mockPhotos.searchPhotos(query: any(named: 'query')))
            .thenAnswer((_) async => []);
        when(() => mockFavorites.isFavorite(any())).thenAnswer((_) async => false);
        when(() => mockFavorites.watchFavoriteStatus(any()))
            .thenAnswer((_) => const Stream.empty());
      },
      act: (c) => c.loadCountryDetail(_country),
      expect: () => [
        isA<CountryDetailLoading>(),
        isA<CountryDetailLoaded>()
            .having((s) => s.news, 'news', isEmpty),
      ],
    );
  });

  group('toggleFavorite', () {
    final loadedState = CountryDetailLoaded(
      country: _country,
      news: [_article],
      photos: const [_photo],
      isFavorite: false,
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'adds to favorites when not yet favorited',
      build: build,
      seed: () => loadedState,
      setUp: () {
        when(() => mockFavorites.addToFavorites(any(), any()))
            .thenAnswer((_) async {});
      },
      act: (c) => c.toggleFavorite(),
      expect: () => [],
      verify: (_) =>
          verify(() => mockFavorites.addToFavorites('AUS', _country)).called(1),
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'removes from favorites when already favorited',
      build: build,
      seed: () => loadedState.copyWith(isFavorite: true),
      setUp: () {
        when(() => mockFavorites.removeFromFavorites(any()))
            .thenAnswer((_) async {});
      },
      act: (c) => c.toggleFavorite(),
      expect: () => [],
      verify: (_) =>
          verify(() => mockFavorites.removeFromFavorites('AUS')).called(1),
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'no-ops when state is not CountryDetailLoaded',
      build: build,
      act: (c) => c.toggleFavorite(),
      expect: () => [],
      verify: (_) {
        verifyNever(() => mockFavorites.addToFavorites(any(), any()));
        verifyNever(() => mockFavorites.removeFromFavorites(any()));
      },
    );

    blocTest<CountryDetailCubit, CountryDetailState>(
      'emits Error when repository throws',
      build: build,
      seed: () => loadedState,
      setUp: () => when(() => mockFavorites.addToFavorites(any(), any()))
          .thenThrow(Exception('db error')),
      act: (c) => c.toggleFavorite(),
      expect: () => [isA<CountryDetailError>()],
    );
  });
}
