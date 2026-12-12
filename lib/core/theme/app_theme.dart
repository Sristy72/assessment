
import 'package:flutter/material.dart';

import 'app_colours.dart';
import 'app_dimentions.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static const String _inter = 'Inter';
  static const String _hindSiliguri = 'HindSiliguri';

  static String fontFor(Locale locale) =>
      locale.languageCode == 'bn' ? _hindSiliguri : _inter;

  // Light Theme
  static final ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.background,
    primaryContainer: AppColors.background,
    onPrimaryContainer: AppColors.textPrimary,
    secondary: AppColors.primary,
    onSecondary: AppColors.background,
    error: AppColors.error,
    onError: AppColors.background,
    errorContainer: AppColors.background,
    onErrorContainer: AppColors.error,
    surface: AppColors.background,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textPrimary,
    outline: AppColors.primary,
    outlineVariant: AppColors.background,
    inverseSurface: AppColors.textPrimary,
    onInverseSurface: AppColors.background,
    inversePrimary: AppColors.primary,
    shadow: AppColors.textPrimary,
    scrim: AppColors.textPrimary,
  );

  // Dark Theme
  static final ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: AppColors.textPrimary,
    primaryContainer: AppColors.textPrimary,
    onPrimaryContainer: AppColors.background,
    secondary: AppColors.primary,
    onSecondary: AppColors.textPrimary,
    error: AppColors.error,
    onError: AppColors.textPrimary,
    errorContainer: AppColors.textPrimary,
    onErrorContainer: AppColors.error,
    surface: AppColors.textPrimary,
    onSurface: AppColors.background,
    onSurfaceVariant: AppColors.background,
    outline: AppColors.primary,
    outlineVariant: AppColors.textPrimary,
    inverseSurface: AppColors.background,
    onInverseSurface: AppColors.textPrimary,
    inversePrimary: AppColors.primary,
    shadow: Colors.black,
    scrim: Colors.black,
  );

  static ThemeData lightTheme(Locale locale) =>
      _build(_lightScheme, fontFor(locale), false);

  static ThemeData darkTheme(Locale locale) =>
      _build(_darkScheme, fontFor(locale), true);

  static ThemeData _build(
      ColorScheme scheme,
      String font,
      bool isDark,
      ) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: font,
      fontFamilyFallback: const [
        _inter,
        _hindSiliguri,
      ],
      scaffoldBackgroundColor: scheme.surface,
    );

    final text = AppTextStyles.textTheme(
      base.textTheme,
      scheme,
      font,
    );

    return base.copyWith(
      textTheme: text,

      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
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
          borderRadius: BorderRadius.circular(
            AppDimensions.radiusMedium,
          ),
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
        dragHandleColor: scheme.primary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusSheet),
          ),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
              ? scheme.onPrimary
              : scheme.onSurface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surface,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.onSurface,
        ),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        refreshBackgroundColor: scheme.surface,
      ),

      dividerTheme: DividerThemeData(
        color: scheme.primary,
        space: 1,
        thickness: 1,
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.background,
        ),
      ),
    );
  }
}
