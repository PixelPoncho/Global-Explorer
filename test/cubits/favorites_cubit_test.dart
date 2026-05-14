import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/presentation/pages/favorites/cubit/favorites_cubit.dart';

class MockFavoritesRepository extends Mock implements FavoritesRepository {}

const _au = Country(
  code: 'AUS',
  name: 'Australia',
  flagEmoji: '🇦🇺',
  region: 'Oceania',
  population: 25000000,
);

const _de = Country(
  code: 'DEU',
  name: 'Germany',
  flagEmoji: '🇩🇪',
  region: 'Europe',
  population: 83000000,
);

void main() {
  late MockFavoritesRepository mockRepo;

  setUpAll(() => registerFallbackValue(_au));

  setUp(() => mockRepo = MockFavoritesRepository());

  FavoriteCubit build() => FavoriteCubit(favoritesRepository: mockRepo);

  group('watchFavorites', () {
    blocTest<FavoriteCubit, FavoritesState>(
      'emits [Loading, Loaded] with favorites from stream',
      build: build,
      setUp: () => when(() => mockRepo.watchFavorites())
          .thenAnswer((_) => Stream.value([_au, _de])),
      act: (c) => c.watchFavorites(),
      expect: () => [
        isA<FavoritesLoading>(),
        isA<FavoritesLoaded>()
            .having((s) => s.favorites, 'favorites', [_au, _de]),
      ],
    );

    blocTest<FavoriteCubit, FavoritesState>(
      'emits [Loading, Loaded(empty)] when no favorites',
      build: build,
      setUp: () => when(() => mockRepo.watchFavorites())
          .thenAnswer((_) => Stream.value([])),
      act: (c) => c.watchFavorites(),
      expect: () => [
        isA<FavoritesLoading>(),
        isA<FavoritesLoaded>()
            .having((s) => s.favorites, 'favorites', isEmpty),
      ],
    );

    blocTest<FavoriteCubit, FavoritesState>(
      'emits [Loading, Error] when stream errors',
      build: build,
      setUp: () => when(() => mockRepo.watchFavorites())
          .thenAnswer((_) => Stream.error(Exception('db error'))),
      act: (c) => c.watchFavorites(),
      expect: () => [
        isA<FavoritesLoading>(),
        isA<FavoritesError>(),
      ],
    );

    blocTest<FavoriteCubit, FavoritesState>(
      'emits multiple Loaded states as stream emits',
      build: build,
      setUp: () => when(() => mockRepo.watchFavorites()).thenAnswer(
        (_) => Stream.fromIterable([
          [_au],
          [_au, _de],
        ]),
      ),
      act: (c) => c.watchFavorites(),
      expect: () => [
        isA<FavoritesLoading>(),
        isA<FavoritesLoaded>()
            .having((s) => s.favorites.length, 'length', 1),
        isA<FavoritesLoaded>()
            .having((s) => s.favorites.length, 'length', 2),
      ],
    );
  });

  group('toggleFavorite', () {
    blocTest<FavoriteCubit, FavoritesState>(
      'removes country when already a favorite',
      build: build,
      setUp: () {
        when(() => mockRepo.isFavorite(any())).thenAnswer((_) async => true);
        when(() => mockRepo.removeFromFavorites(any()))
            .thenAnswer((_) async {});
      },
      act: (c) => c.toggleFavorite(_au),
      expect: () => [],
      verify: (_) {
        verify(() => mockRepo.removeFromFavorites('AUS')).called(1);
        verifyNever(() => mockRepo.addToFavorites(any(), any()));
      },
    );

    blocTest<FavoriteCubit, FavoritesState>(
      'adds country when not a favorite',
      build: build,
      setUp: () {
        when(() => mockRepo.isFavorite(any())).thenAnswer((_) async => false);
        when(() => mockRepo.addToFavorites(any(), any()))
            .thenAnswer((_) async {});
      },
      act: (c) => c.toggleFavorite(_au),
      expect: () => [],
      verify: (_) {
        verify(() => mockRepo.addToFavorites('AUS', _au)).called(1);
        verifyNever(() => mockRepo.removeFromFavorites(any()));
      },
    );

    blocTest<FavoriteCubit, FavoritesState>(
      'emits Error when repository throws',
      build: build,
      setUp: () => when(() => mockRepo.isFavorite(any()))
          .thenThrow(Exception('db error')),
      act: (c) => c.toggleFavorite(_au),
      expect: () => [isA<FavoritesError>()],
    );
  });
}
