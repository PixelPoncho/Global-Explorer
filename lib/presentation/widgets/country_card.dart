// List tile for a single country — flag image, name, region, population, capital.
//
// onFavoriteTap being null drives two rendering modes: with it the card shows an
// animated heart button (used on Explore and Favorites lists); without it a chevron
// is shown (used in contexts where tapping navigates rather than toggles). The
// AnimatedSwitcher on the heart uses a ValueKey so Flutter treats filled/unfilled
// as distinct widgets and plays the crossfade rather than replacing in-place.

import 'package:flutter/material.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/presentation/widgets/flag_image.dart';

class CountryCard extends StatelessWidget {
  final Country country;
  final VoidCallback onTap;
  final VoidCallback? onFavoriteTap;

  const CountryCard({
    super.key,
    required this.country,
    required this.onTap,
    this.onFavoriteTap,
  });

  /// Renders the list tile with flag, name, region, population, capital, and favorite/chevron action.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        mouseCursor: SystemMouseCursors.click,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              FlagImage(code: country.code),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      country.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      (country.subregion?.isNotEmpty ?? false)
                          ? '${country.subregion}, ${country.region}'
                          : country.region,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.people_outline,
                            size: 14, color: colorScheme.outline),
                        const SizedBox(width: 4),
                        Text(
                          country.formattedPopulation,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.outline,
                          ),
                        ),
                        if (country.capital != null) ...[
                          const SizedBox(width: 12),
                          Icon(Icons.location_on_outlined,
                              size: 14, color: colorScheme.outline),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              country.capital!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.outline,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (onFavoriteTap != null)
                _FavoriteButton(
                  isFavorite: country.isFavorite,
                  onTap: onFavoriteTap!,
                )
              else
                Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;
  const _FavoriteButton({required this.isFavorite, required this.onTap});

  /// Renders an animated filled/unfilled heart icon that crossfades on state change.
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color:
              isFavorite ? Colors.red : Theme.of(context).colorScheme.outline,
        ),
      ),
    );
  }
}
