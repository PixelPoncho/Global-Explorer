// Dependency injection registry using GetIt.
//
// GetIt was chosen over Provider or InheritedWidget because it doesn't require a
// BuildContext. The repositories and cubits can be resolved anywhere, including in
// non-widget code and tests. Registration follows a strict bottom-up order:
// database → Dio instances → services → repositories → cubits, because each layer
// depends on the layer below it. Cubits are lazy singletons so they aren't
// instantiated until first accessed, keeping startup time low.

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:global_explorer/config/dio_provider.dart';
import 'package:global_explorer/data/database/app_database.dart';
import 'package:global_explorer/data/datasources/remote/countries_api_service.dart';
import 'package:global_explorer/data/datasources/remote/news_api_service.dart';
import 'package:global_explorer/data/datasources/remote/unsplash_api_service.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/data/repositories/news_repository.dart';
import 'package:global_explorer/data/repositories/photo_repository.dart';
import 'package:global_explorer/presentation/pages/explore/cubit/country_cubit.dart';
import 'package:global_explorer/presentation/pages/favorites/cubit/favorites_cubit.dart';

final getIt = GetIt.instance;

/// Register all app dependencies. Call once in main() before runApp().
/// Order: database → Dio instances → services → repositories → cubits (lazy).
Future<void> setupServiceLocator() async {
  // Phase 1: Database
  final database = AppDatabase();
  getIt.registerSingleton<AppDatabase>(database);

  // Phase 2: Dio instances (one per API: different base URLs and auth schemes)
  getIt.registerSingleton<Dio>(
    DioProvider.createRestCountriesDio(),
    instanceName: 'restCountries',
  );
  getIt.registerSingleton<Dio>(
    DioProvider.createNewsApiDio(),
    instanceName: 'newsApi',
  );
  getIt.registerSingleton<Dio>(
    DioProvider.createUnsplashDio(),
    instanceName: 'unsplash',
  );

  // Phase 3: Services (stateless HTTP wrappers; one per external API)
  getIt.registerSingleton<CountriesApiService>(
    CountriesApiService(getIt<Dio>(instanceName: 'restCountries')),
  );
  getIt.registerSingleton<NewsApiService>(
    NewsApiService(getIt<Dio>(instanceName: 'newsApi')),
  );
  getIt.registerSingleton<UnsplashApiService>(
    UnsplashApiService(getIt<Dio>(instanceName: 'unsplash')),
  );

  // Phase 4: Repositories (cache strategy, error mapping, retries)
  getIt.registerSingleton<CountryRepository>(
    CountryRepository(
      apiService: getIt<CountriesApiService>(),
      database: getIt<AppDatabase>(),
    ),
  );
  getIt.registerSingleton<NewsRepository>(
    NewsRepository(
      apiService: getIt<NewsApiService>(),
      database: getIt<AppDatabase>(),
    ),
  );
  getIt.registerSingleton<PhotoRepository>(
    PhotoRepository(
      apiService: getIt<UnsplashApiService>(),
      database: getIt<AppDatabase>(),
    ),
  );
  getIt.registerSingleton<FavoritesRepository>(
    FavoritesRepository(
      database: getIt<AppDatabase>(),
    ),
  );

  // Phase 5: Cubits (lazy: not created until first accessed)
  getIt.registerLazySingleton<CountryCubit>(
    () => CountryCubit(
      countryRepository: getIt<CountryRepository>(),
    ),
  );
  getIt.registerLazySingleton<FavoriteCubit>(
    () => FavoriteCubit(
      favoritesRepository: getIt<FavoritesRepository>(),
    ),
  );
}

/// Reset all registrations. Used in tests to start with a clean slate.
Future<void> resetServiceLocator() async {
  final db = getIt<AppDatabase>();
  await db.close();
  await getIt.reset();
}
