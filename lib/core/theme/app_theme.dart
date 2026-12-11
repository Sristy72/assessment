import 'package:flutter/material.dart';

import 'app_colours.dart';
import 'app_dimentions.dart';
import 'app_text_styles.dart';

/// Light and dark themes built from the design kit tokens.
///
/// English uses Inter. Bangla uses Hind Siliguri, picked by [fontFor].
class AppTheme {
  AppTheme._();

  static const _inter = 'Inter';
  static const _hindSiliguri = 'HindSiliguri';

  static String fontFor(Locale locale) =>
      locale.languageCode == 'bn' ? _hindSiliguri : _inter;

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    // #0E7490 instead of the brief's #0891B2 for text and filled controls:
    // white on #0891B2 is 3.7:1, white on #0E7490 is 5.4:1 (WCAG AA).
    primary: Color(0xFF0E7490),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE6F6FA),
    onPrimaryContainer: Color(0xFF0E7490),
    secondary: Color(0xFF0891B2),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFE5484D),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDECEC),
    onErrorContainer: Color(0xFFC8323A),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0F2530),
    onSurfaceVariant: Color(0xFF4F6874),
    surfaceContainerHighest: Color(0xFFEAF1F4),
    outline: Color(0xFFD7E3E8),
    outlineVariant: Color(0xFFE3ECEF),
    inverseSurface: Color(0xFF0F2530),
    onInverseSurface: Color(0xFFE6F1F4),
    inversePrimary: Color(0xFF67D4EC),
    shadow: Color(0xFF0F2530),
    scrim: Color(0xFF0F2530),
  );

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF22B8DA),
    onPrimary: Color(0xFF04232C),
    primaryContainer: Color(0xFF0C3D4A),
    onPrimaryContainer: Color(0xFFA6E9F7),
    secondary: Color(0xFF22B8DA),
    onSecondary: Color(0xFF04232C),
    error: Color(0xFFFF6B70),
    onError: Color(0xFF2B0A0C),
    errorContainer: Color(0xFF3B1A1D),
    onErrorContainer: Color(0xFFFF8A8E),
    surface: Color(0xFF12262F),
    onSurface: Color(0xFFE4EFF3),
    onSurfaceVariant: Color(0xFF9BB3BE),
    surfaceContainerHighest: Color(0xFF1A323D),
    outline: Color(0xFF24414D),
    outlineVariant: Color(0xFF1D3641),
    inverseSurface: Color(0xFFE4EFF3),
    onInverseSurface: Color(0xFF0F2530),
    inversePrimary: Color(0xFF0E7490),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static ThemeData lightTheme(Locale locale) =>
      _build(_lightScheme, AppColors.light, fontFor(locale));

  static ThemeData darkTheme(Locale locale) =>
      _build(_darkScheme, AppColors.dark, fontFor(locale));

  static ThemeData _build(ColorScheme scheme, AppColors app, String font) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: font,
      fontFamilyFallback: const [_inter, _hindSiliguri],
      scaffoldBackgroundColor: app.background,
      extensions: [app],
    );

    final text = AppTextStyles.textTheme(base.textTheme, scheme, font);

    return base.copyWith(
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: app.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleLarge,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        actionTextColor: scheme.inversePrimary,
        contentTextStyle: text.labelLarge?.copyWith(
          color: scheme.onInverseSurface,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        ),
        insetPadding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingMedium,
          0,
          AppDimensions.paddingMedium,
          AppDimensions.paddingMedium,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        showDragHandle: true,
        dragHandleColor: scheme.outline,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusSheet),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? scheme.onPrimary : app.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surfaceContainerHighest,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.outline,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: app.brand,
        refreshBackgroundColor: scheme.surface,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        space: 1,
        thickness: 1,
      ),
    );
  }
}
