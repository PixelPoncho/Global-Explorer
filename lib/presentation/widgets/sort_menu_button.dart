// Popup sort menu shared by the Explore and Favorites tabs.
//
// The active item is highlighted by comparing currentSort against the string
// keys ('name_asc', 'name_desc', 'population', 'population_asc'). These keys
// mirror the sortOrder field in CountrySuccess and FavoritesLoaded so the menu
// and the cubit always agree on which option is active.

import 'package:flutter/material.dart';

class SortMenuButton extends StatelessWidget {
  final void Function(String) onSelected;
  final String? currentSort;

  const SortMenuButton({
    super.key,
    required this.onSelected,
    this.currentSort,
  });

  /// Build a single menu item, highlighting it if it matches [currentSort].
  PopupMenuItem<String> _item(
    BuildContext context,
    String value,
    IconData icon,
    String label,
  ) {
    final isActive = currentSort == value;
    final color = isActive ? Theme.of(context).colorScheme.primary : null;
    return PopupMenuItem(
      value: value,
      child: Row(children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: isActive ? FontWeight.w600 : null,
          ),
        ),
      ]),
    );
  }

  /// Renders the sort icon button that opens the four-option popup menu.
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: PopupMenuButton<String>(
        icon: const Icon(Icons.sort),
        tooltip: 'Sort',
        onSelected: onSelected,
        itemBuilder: (ctx) => [
          _item(ctx, 'name_asc', Icons.sort_by_alpha, 'Name A→Z'),
          _item(ctx, 'name_desc', Icons.sort_by_alpha, 'Name Z→A'),
          _item(ctx, 'population', Icons.people, 'Population ↓'),
          _item(ctx, 'population_asc', Icons.people, 'Population ↑'),
        ],
      ),
    );
  }
}
