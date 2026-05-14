// Reusable AppBar action button that toggles between light and dark theme.
//
// Reads MediaQuery.platformBrightnessOf to resolve the effective brightness when
// the current ThemeMode is "system". This ensures the icon reflects what the user
// actually sees rather than just reading the stored ThemeMode value. After a tap,
// the mode is pinned to ThemeMode.light or ThemeMode.dark (never back to system)
// so subsequent toggles are predictable regardless of the OS setting.

import 'package:flutter/material.dart';
import 'package:global_explorer/main.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  /// Resolves the effective brightness (including system mode) and renders the appropriate icon.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        final isDark = mode == ThemeMode.dark ||
            (mode == ThemeMode.system &&
                MediaQuery.platformBrightnessOf(context) == Brightness.dark);
        return IconButton(
          icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
          mouseCursor: SystemMouseCursors.click,
          onPressed: () =>
              themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark,
        );
      },
    );
  }
}
