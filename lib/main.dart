// App entry point and root widget for Global Explorer.
import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (_, mode, __) => MaterialApp.router(
        title: 'Global Explorer'
      ),
    );
  }
}
