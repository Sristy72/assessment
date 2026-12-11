import 'package:flutter/material.dart';

import 'app_state_view.dart';

/// Error state with a filled Retry button. All text is passed in,
/// so it can be translated.
class AppErrorWidget extends StatelessWidget {
  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;
  final IconData icon;

  const AppErrorWidget({
    super.key,
    required this.title,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
    this.icon = Icons.cloud_off_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return StateView(
      icon: icon,
      tone: StateTone.error,
      filledAction: true,
      title: title,
      message: message,
      actionLabel: retryLabel,
      actionIcon: Icons.refresh_rounded,
      onAction: onRetry,
    );
  }
}
