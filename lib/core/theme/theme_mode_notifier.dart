import 'package:flutter/material.dart';

/// Light or dark, chosen in the settings sheet.
///
/// Commit 1 only: a plain ValueNotifier so the switch works before state
/// management. Commit 2 replaces it with a Riverpod provider.
final themeModeNotifier = ValueNotifier<ThemeMode>(ThemeMode.light);
