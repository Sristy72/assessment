import 'package:flutter/material.dart';

/// Text sizes from the design kit. Colours come from the [ColorScheme],
/// so the same styles work in light and dark mode.
class AppTextStyles {
  AppTextStyles._();

  static TextTheme textTheme(TextTheme base, ColorScheme scheme, String font) {
    return base
        .copyWith(
          // App bar title "Notices"
          headlineSmall: const TextStyle(
            fontSize: 26,
            height: 34 / 26,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
          // Empty / error title, sheet title
          titleLarge: const TextStyle(
            fontSize: 20,
            height: 28 / 20,
            fontWeight: FontWeight.w700,
          ),
          // Card title (unread weight; read cards override to w500)
          titleMedium: const TextStyle(
            fontSize: 15.5,
            height: 21 / 15.5,
            fontWeight: FontWeight.w700,
          ),
          // Expanded notice text
          bodyMedium: const TextStyle(
            fontSize: 14,
            height: 21 / 14,
            fontWeight: FontWeight.w400,
          ),
          // State messages
          bodyLarge: const TextStyle(
            fontSize: 14.5,
            height: 22 / 14.5,
            fontWeight: FontWeight.w400,
          ),
          // Meta line "4:00 PM • Exams"
          bodySmall: const TextStyle(
            fontSize: 12.5,
            height: 18 / 12.5,
            fontWeight: FontWeight.w400,
          ),
          // Buttons and chips
          labelLarge: const TextStyle(
            fontSize: 14,
            height: 20 / 14,
            fontWeight: FontWeight.w600,
          ),
          // "New" label, counts
          labelSmall: const TextStyle(
            fontSize: 12,
            height: 16 / 12,
            fontWeight: FontWeight.w700,
          ),
        )
        .apply(
          bodyColor: scheme.onSurface,
          displayColor: scheme.onSurface,
          fontFamily: font,
        );
  }
}
