import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/presentation/pages/explore/cubit/country_cubit.dart';

class MockCountryRepository extends Mock implements CountryRepository {}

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
  late MockCountryRepository mockRepo;

  setUp(() => mockRepo = MockCountryRepository());

  CountryCubit build() => CountryCubit(countryRepository: mockRepo);

  CountrySuccess successSeed({List<Country> countries = const [_au, _de]}) =>
      CountrySuccess(
        countries: countries,
        totalCount: countries.length,
        filteredCount: countries.length,
        query: '',
        selectedRegion: null,
        isSearching: false,
        lastUpdated: DateTime(2024),
      );

  group('loadCountries', () {
    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Success] on success, sorted A→Z',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenAnswer((_) async => [_de, _au]), // reversed — verifies sort
      act: (c) => c.loadCountries(),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountrySuccess>()
            .having((s) => s.countries, 'countries', [_au, _de])
            .having((s) => s.totalCount, 'totalCount', 2)
            .having((s) => s.sortOrder, 'sortOrder', 'name_asc'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Error] on repository exception',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries()).thenThrow(
        CountryRepositoryException('Network error', code: 'network_error'),
      ),
      act: (c) => c.loadCountries(),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryError>().having((s) => s.code, 'code', 'network_error'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Error] on unexpected exception',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenThrow(Exception('unexpected')),
      act: (c) => c.loadCountries(),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryError>()
            .having((s) => s.code, 'code', 'unknown_error'),
      ],
    );
  });

  group('searchCountries', () {
    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Success] with matching results after debounce',
      build: build,
      setUp: () => when(() => mockRepo.searchCountries(query: 'aus'))
          .thenAnswer((_) async => [_au]),
      act: (c) => c.searchCountries('aus'),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        isA<CountryLoading>().having((s) => s.loadingType, 'type', 'search'),
        isA<CountrySuccess>()
            .having((s) => s.countries, 'countries', [_au])
            .having((s) => s.isSearching, 'isSearching', true),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Empty] when no results match query',
      build: build,
      setUp: () => when(() => mockRepo.searchCountries(query: 'xyz'))
          .thenAnswer((_) async => []),
      act: (c) => c.searchCountries('xyz'),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryEmpty>().having((s) => s.query, 'query', 'xyz'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Error] on repository exception during search',
      build: build,
      setUp: () => when(() => mockRepo.searchCountries(query: 'error'))
          .thenThrow(CountryRepositoryException('fail', code: 'search_error')),
      act: (c) => c.searchCountries('error'),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryError>().having((s) => s.code, 'code', 'search_error'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits Success with all countries when query is empty',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenAnswer((_) async => [_au, _de]),
      act: (c) async {
        await c.loadCountries();
        await c.searchCountries('');
      },
      skip: 2,
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.length, 'length', 2)
            .having((s) => s.isSearching, 'isSearching', false),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits nothing when query is empty and no countries cached',
      build: build,
      act: (c) => c.searchCountries(''),
      expect: () => [],
    );
  });

  group('filterByRegion', () {
    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Success] with region-filtered countries',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenAnswer((_) async => [_au, _de]),
      act: (c) async {
        await c.loadCountries();
        await c.filterByRegion('Oceania');
      },
      skip: 2,
      expect: () => [
        isA<CountryLoading>(),
        isA<CountrySuccess>()
            .having((s) => s.countries, 'filtered', [_au])
            .having((s) => s.selectedRegion, 'region', 'Oceania')
            .having((s) => s.filteredCount, 'filteredCount', 1),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Empty] when no countries in region',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenAnswer((_) async => [_au, _de]),
      act: (c) async {
        await c.loadCountries();
        await c.filterByRegion('Antarctica');
      },
      skip: 2,
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryEmpty>(),
      ],
    );
  });

  group('clearSearch', () {
    blocTest<CountryCubit, CountryState>(
      'resets to all countries, clears region and query',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries())
          .thenAnswer((_) async => [_au, _de]),
      act: (c) async {
        await c.loadCountries();
        await c.filterByRegion('Europe');
        await c.clearSearch();
      },
      skip: 4,
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.length, 'length', 2)
            .having((s) => s.selectedRegion, 'region', isNull)
            .having((s) => s.query, 'query', ''),
      ],
    );
  });

  group('sortByName', () {
    blocTest<CountryCubit, CountryState>(
      'sorts A→Z and sets sortOrder',
      build: build,
      seed: () => successSeed(countries: [_de, _au]),
      act: (c) => c.sortByName(),
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.first.name, 'first', 'Australia')
            .having((s) => s.sortOrder, 'sortOrder', 'name_asc'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'sorts Z→A and sets sortOrder',
      build: build,
      seed: () => successSeed(countries: [_au, _de]),
      act: (c) => c.sortByName(ascending: false),
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.first.name, 'first', 'Germany')
            .having((s) => s.sortOrder, 'sortOrder', 'name_desc'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'no-ops when state is not CountrySuccess',
      build: build,
      act: (c) => c.sortByName(),
      expect: () => [],
    );
  });

  group('sortByPopulation', () {
    blocTest<CountryCubit, CountryState>(
      'sorts highest population first and sets sortOrder',
      build: build,
      seed: () => successSeed(countries: [_au, _de]),
      act: (c) => c.sortByPopulation(),
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.first.name, 'first', 'Germany')
            .having((s) => s.sortOrder, 'sortOrder', 'population'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'sorts lowest population first and sets sortOrder',
      build: build,
      seed: () => successSeed(countries: [_de, _au]),
      act: (c) => c.sortByPopulation(ascending: true),
      expect: () => [
        isA<CountrySuccess>()
            .having((s) => s.countries.first.name, 'first', 'Australia')
            .having((s) => s.sortOrder, 'sortOrder', 'population_asc'),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'no-ops when state is not CountrySuccess',
      build: build,
      act: (c) => c.sortByPopulation(),
      expect: () => [],
    );
  });

  group('retryLoad', () {
    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Success] and force-refreshes',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries(forceRefresh: true))
          .thenAnswer((_) async => [_au]),
      act: (c) => c.retryLoad(),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountrySuccess>().having((s) => s.countries, 'countries', [_au]),
      ],
    );

    blocTest<CountryCubit, CountryState>(
      'emits [Loading, Error] on failure',
      build: build,
      setUp: () => when(() => mockRepo.getAllCountries(forceRefresh: true))
          .thenThrow(CountryRepositoryException('fail', code: 'retry_error')),
      act: (c) => c.retryLoad(),
      expect: () => [
        isA<CountryLoading>(),
        isA<CountryError>(),
      ],
    );
  });
}
