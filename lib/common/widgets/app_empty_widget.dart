import 'package:flutter/material.dart';

import 'app_state_view.dart';

/// Empty or "nothing left" state: icon, title, message and one outlined
/// button. All text is passed in, so it can be translated.
class AppEmptyWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onAction;

  /// Small dots around the icon ("You're all caught up").
  final bool sparkles;

  const AppEmptyWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.actionIcon,
    required this.onAction,
    this.sparkles = false,
  });

  @override
  Widget build(BuildContext context) {
    return StateView(
      icon: icon,
      title: title,
      message: message,
      actionLabel: actionLabel,
      actionIcon: actionIcon,
      onAction: onAction,
      sparkles: sparkles,
    );
  }
}
