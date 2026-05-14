// App entry point and root widget for Global Explorer.
//
// Theme toggling is handled here via a top-level ValueNotifier<ThemeMode> rather
// than a full Cubit because theme is app-global state with no business logic. A
// lightweight notifier avoids the ceremony of events/states for a single toggle.
// The ValueListenableBuilder rebuilds only MaterialApp.router, not the whole tree.

import 'package:flutter/material.dart';
import 'package:global_explorer/config/app_theme.dart';
import 'package:global_explorer/config/router.dart';
import 'package:global_explorer/service_locator.dart';

final themeModeNotifier = ValueNotifier(ThemeMode.system);

/// Initialise the service locator and launch the app.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const GlobalExplorerApp());
}

class GlobalExplorerApp extends StatelessWidget {
  const GlobalExplorerApp({super.key});

  /// Wraps MaterialApp.router in a ValueListenableBuilder so only the router rebuilds on theme change.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (_, mode, __) => MaterialApp.router(
        title: 'Global Explorer',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: mode,
        routerConfig: appRouter,
      ),
    );
  }
}
