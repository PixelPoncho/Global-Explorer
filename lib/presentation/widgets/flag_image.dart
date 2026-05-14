// Shared flag image widget used by CountryCard and the detail page AppBar.
//
// Extracted into a shared widget so both screens render the flag identically from
// the same source (flagcdn.com/w80/). Width and height are parameterised so the
// card (52×36) and AppBar (48×33) can size it appropriately without duplication.
// Falls back to the ISO country code text if the image fails to load.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class FlagImage extends StatelessWidget {
  final String code;
  final double width;
  final double height;

  const FlagImage({
    super.key,
    required this.code,
    this.width = 52,
    this.height = 36,
  });

  /// Loads the flag from flagcdn.com and falls back to the ISO code text on error.
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: colorScheme.outlineVariant, width: 0.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5.5),
        child: CachedNetworkImage(
          imageUrl: 'https://flagcdn.com/w80/${code.toLowerCase()}.png',
          fit: BoxFit.cover,
          placeholder: (_, __) => const SizedBox.shrink(),
          errorWidget: (_, __, ___) => Center(
            child: Text(
              code,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
