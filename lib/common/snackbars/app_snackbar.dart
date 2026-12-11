import 'package:flutter/material.dart';

class AppSnackbar {
  AppSnackbar._();

  /// Shows [message]. Pass [actionLabel] and [onAction] for a button
  /// such as "Retry" or "Undo".
  static void show(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: actionLabel == null || onAction == null
              ? null
              : SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }
}
