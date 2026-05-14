// Favorites tab — saved countries with search, region filter, and sort.
//
// watchFavorites() is called in initState so the Drift stream subscription is
// created once and survives rebuilds. Search and filter run locally against the
// in-memory list inside FavoriteCubit, so no extra DB queries are needed.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:global_explorer/presentation/pages/favorites/cubit/favorites_cubit.dart';
import 'package:global_explorer/presentation/widgets/country_card.dart';
import 'package:global_explorer/presentation/widgets/app_error_widget.dart';
import 'package:global_explorer/presentation/widgets/loading_shimmer.dart';
import 'package:global_explorer/presentation/widgets/region_filter_bar.dart';
import 'package:global_explorer/presentation/widgets/sort_menu_button.dart';
import 'package:global_explorer/presentation/widgets/theme_toggle_button.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final _searchController = TextEditingController();

  /// Start the Drift favorites stream so the list stays live for the cubit's lifetime.
  @override
  void initState() {
    super.initState();
    context.read<FavoriteCubit>().watchFavorites();
  }

  /// Dispose the TextEditingController to release resources.
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Translate the sort menu value string into the appropriate cubit sort call.
  void _onSortSelected(String value, FavoriteCubit cubit) {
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
    final cubit = context.read<FavoriteCubit>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 48,
        title: const Text('Favorites'),
        actions: [
          const ThemeToggleButton(),
          BlocSelector<FavoriteCubit, FavoritesState, String?>(
            selector: (state) =>
                state is FavoritesLoaded ? state.sortOrder : null,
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
                  onChanged: (q) => cubit.searchFavorites(q),
                  decoration: InputDecoration(
                    hintText: 'Search favorites…',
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
              BlocBuilder<FavoriteCubit, FavoritesState>(
                buildWhen: (prev, curr) =>
                    (prev is FavoritesLoaded ? prev.selectedRegion : null) !=
                    (curr is FavoritesLoaded ? curr.selectedRegion : null),
                builder: (context, state) {
                  final selectedRegion =
                      state is FavoritesLoaded ? state.selectedRegion : null;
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
      body: BlocBuilder<FavoriteCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const CountryListShimmer(itemCount: 4);
          }
          if (state is FavoritesError) {
            return AppErrorWidget(
              message: state.message,
              icon: Icons.error_outline_rounded,
            );
          }
          if (state is FavoritesLoaded) {
            if (state.favorites.isEmpty) return const _EmptyFavorites();
            if (state.displayed.isEmpty) {
              return AppErrorWidget(
                message: state.query.isNotEmpty
                    ? 'No favorites matching "${state.query}"'
                    : 'No favorites in ${state.selectedRegion}',
                icon: Icons.search_off_rounded,
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: state.displayed.length,
              itemBuilder: (context, i) {
                final country = state.displayed[i].copyWith(isFavorite: true);
                return CountryCard(
                  country: country,
                  onTap: () => context.push(
                    '/favorites/country/${country.code}',
                    extra: country,
                  ),
                  onFavoriteTap: () => cubit.toggleFavorite(country),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites();

  /// Renders the centered empty-state prompt shown when the favorites list is empty.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 80,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text('No favorites yet', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Tap ♡ on any country to save it here.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
