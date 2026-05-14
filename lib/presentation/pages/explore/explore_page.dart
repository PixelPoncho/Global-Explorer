// Explore tab — browse, search, and filter all countries.
//
// The page is a StatefulWidget only to own the TextEditingController lifecycle.
// All state (countries, loading, errors) lives in CountryCubit, accessed via
// context.read/BlocBuilder. The search field calls cubit.searchCountries() on
// every keystroke; debouncing happens inside the cubit so this widget stays dumb.
// RegionFilterBar and the sort PopupMenuButton talk to the same cubit.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:global_explorer/presentation/pages/explore/cubit/country_cubit.dart';
import 'package:global_explorer/presentation/pages/favorites/cubit/favorites_cubit.dart';
import 'package:global_explorer/presentation/widgets/country_card.dart';
import 'package:global_explorer/presentation/widgets/app_error_widget.dart';
import 'package:global_explorer/presentation/widgets/loading_shimmer.dart';
import 'package:global_explorer/presentation/widgets/region_filter_bar.dart';
import 'package:global_explorer/presentation/widgets/sort_menu_button.dart';
import 'package:global_explorer/presentation/widgets/theme_toggle_button.dart';
import 'package:global_explorer/service_locator.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final _searchController = TextEditingController();

  /// Trigger the initial country load as soon as the widget is mounted.
  @override
  void initState() {
    super.initState();
    context.read<CountryCubit>().loadCountries();
  }

  /// Dispose the TextEditingController to release resources.
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Translate the sort menu value string into the appropriate cubit sort call.
  void _onSortSelected(String value, CountryCubit cubit) {
    switch (value) {
      case 'name_asc':
        cubit.sortByName();
      case 'name_desc':
        cubit.sortByName(ascending: false);
      case 'population':
        cubit.sortByPopulation();
      case 'population_asc':
        cubit.sortByPopulation(ascending: true);
    }
  }

  /// Renders the AppBar with search, region filter, sort, and the BlocBuilder body.
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountryCubit>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 48,
        title: const Text('Explore'),
        actions: [
          const ThemeToggleButton(),
          BlocSelector<CountryCubit, CountryState, String?>(
            selector: (state) =>
                state is CountrySuccess ? state.sortOrder : null,
            builder: (_, sortOrder) => SortMenuButton(
              currentSort: sortOrder,
              onSelected: (v) => _onSortSelected(v, cubit),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (q) => cubit.searchCountries(q),
                  decoration: InputDecoration(
                    hintText: 'Search countries…',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: ValueListenableBuilder(
                      valueListenable: _searchController,
                      builder: (_, value, __) => value.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                cubit.clearSearch();
                              },
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
              BlocBuilder<CountryCubit, CountryState>(
                buildWhen: (prev, curr) =>
                    (prev is CountrySuccess ? prev.selectedRegion : null) !=
                    (curr is CountrySuccess ? curr.selectedRegion : null),
                builder: (context, state) {
                  final selectedRegion =
                      state is CountrySuccess ? state.selectedRegion : null;
                  return RegionFilterBar(
                    selectedRegion: selectedRegion,
                    onRegionSelected: (region) {
                      if (region == null) {
                        _searchController.clear();
                        cubit.clearSearch();
                      } else {
                        cubit.filterByRegion(region);
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<CountryCubit, CountryState>(
        builder: (context, state) {
          if (state is CountryLoading) return const CountryListShimmer();

          if (state is CountryError) {
            return AppErrorWidget(
              message: state.message,
              suggestion: state.code == 'connection_timeout' ||
                      state.code == 'network_error'
                  ? 'Check your internet connection and try again.'
                  : null,
              onRetry: () => cubit.retryLoad(),
            );
          }

          if (state is CountryEmpty) {
            return AppErrorWidget(
              message: 'No results for "${state.query}"',
              suggestion: state.suggestion,
              icon: Icons.search_off_rounded,
            );
          }

          if (state is CountrySuccess) {
            return RefreshIndicator(
              onRefresh: () => cubit.retryLoad(),
              child: _CountryList(countries: state.countries),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _CountryList extends StatelessWidget {
  final List countries;
  const _CountryList({required this.countries});

  /// Renders the country list, syncing isFavorite from FavoriteCubit on each build.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit, FavoritesState>(
      bloc: getIt<FavoriteCubit>(),
      builder: (context, favState) {
        final favCodes = favState is FavoritesLoaded
            ? {for (final c in favState.favorites) c.code}
            : <String>{};

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          itemCount: countries.length,
          itemBuilder: (context, i) {
            final country = countries[i];
            final withFav = country.copyWith(
              isFavorite: favCodes.contains(country.code),
            );
            return CountryCard(
              country: withFav,
              onTap: () =>
                  context.push('/country/${country.code}', extra: withFav),
              onFavoriteTap: () =>
                  getIt<FavoriteCubit>().toggleFavorite(country),
            );
          },
        );
      },
    );
  }
}
