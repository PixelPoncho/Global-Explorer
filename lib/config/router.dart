// App navigation configuration using GoRouter.
//
// CountryDetailCubit is created fresh per navigation via BlocProvider(create:...)
// rather than retrieved as a GetIt singleton. This means each detail page starts
// with clean state and is garbage-collected when the user navigates back

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/presentation/pages/detail/country_detail_page.dart';
import 'package:global_explorer/presentation/pages/explore/explore_page.dart';
import 'package:global_explorer/presentation/pages/explore/cubit/country_cubit.dart';
import 'package:global_explorer/presentation/pages/favorites/favorites_page.dart';
import 'package:global_explorer/presentation/pages/favorites/cubit/favorites_cubit.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/data/repositories/favorites_repository.dart';
import 'package:global_explorer/data/repositories/news_repository.dart';
import 'package:global_explorer/data/repositories/photo_repository.dart';
import 'package:global_explorer/presentation/pages/detail/cubit/country_detail_cubit.dart';
import 'package:global_explorer/presentation/widgets/connectivity_banner.dart';
import 'package:global_explorer/service_locator.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Build the country detail route, scoping a fresh CountryDetailCubit per navigation.
GoRoute _detailRoute() => GoRoute(
      path: 'country/:code',
      builder: (context, state) {
        final country = state.extra as Country;
        return BlocProvider(
          create: (_) => CountryDetailCubit(
            countryRepository: getIt<CountryRepository>(),
            newsRepository: getIt<NewsRepository>(),
            photoRepository: getIt<PhotoRepository>(),
            favoritesRepository: getIt<FavoritesRepository>(),
          ),
          child: CountryDetailPage(country: country),
        );
      },
    );

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          _ShellScaffold(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => BlocProvider.value(
                value: getIt<CountryCubit>(),
                child: const ExplorePage(),
              ),
              routes: [_detailRoute()],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              builder: (context, state) => BlocProvider.value(
                value: getIt<FavoriteCubit>(),
                child: const FavoritesPage(),
              ),
              routes: [_detailRoute()],
            ),
          ],
        ),
      ],
    ),
  ],
);

class _ShellScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const _ShellScaffold({required this.navigationShell});

  /// Renders the persistent bottom nav bar and wraps content in ConnectivityBanner.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConnectivityBanner(child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) =>
            navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
