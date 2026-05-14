// Top-of-screen offline indicator that slides in/out when connectivity changes.
//
// Uses connectivity_plus to stream ConnectivityResult. AnimatedSize smoothly
// expands/collapses the banner rather than jumping. ConnectivityResult.none is
// the only offline value, while all other results (wifi, mobile, etc.) render nothing.

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityBanner extends StatelessWidget {
  final Widget child;
  const ConnectivityBanner({super.key, required this.child});

  /// Streams connectivity state and shows/hides the offline banner above [child].
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ConnectivityResult>(
      stream: Connectivity().onConnectivityChanged,
      builder: (context, snapshot) {
        final isOffline = snapshot.data == ConnectivityResult.none;

        return Column(
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              child: isOffline
                  ? Material(
                      color: Theme.of(context).colorScheme.errorContainer,
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.wifi_off_rounded,
                                size: 18,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onErrorContainer,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'No internet connection',
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onErrorContainer,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            Expanded(child: child),
          ],
        );
      },
    );
  }
}
