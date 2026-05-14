// Horizontally scrollable filter chip row for selecting a continent/region.
//
// The "All" chip passes null to onRegionSelected so callers can distinguish
// a clear-filter action from a specific selection without a sentinel string.
// The _regions list is static and matches the exact region values returned by
// the REST Countries API 
//
// Do NOT rename them without also updating the API query.

import 'package:flutter/material.dart';

const _regions = [
  'Africa',
  'Americas',
  'Antarctic',
  'Asia',
  'Europe',
  'Oceania',
];

class RegionFilterBar extends StatelessWidget {
  final String? selectedRegion;
  final ValueChanged<String?> onRegionSelected;

  const RegionFilterBar({
    super.key,
    required this.selectedRegion,
    required this.onRegionSelected,
  });

  /// Renders the label and horizontally scrollable chip row including the "All" chip.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 0, 4),
          child: Text(
            'Filter by Continent:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            children: [
              _RegionChip(
                label: 'All',
                selected: selectedRegion == null,
                onSelected: () => onRegionSelected(null),
              ),
              ..._regions.map(
                (r) => _RegionChip(
                  label: r,
                  selected: selectedRegion == r,
                  onSelected: () => onRegionSelected(r),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RegionChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _RegionChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  /// Renders a single FilterChip with right margin spacing for the scroll row.
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
        showCheckmark: false,
        mouseCursor: SystemMouseCursors.click,
      ),
    );
  }
}
