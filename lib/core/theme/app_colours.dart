import 'package:flutter/material.dart';

/// Colours from the design kit that have no slot in [ColorScheme].
///
/// Read them with `context.appColors` (see `extentions/context_extention.dart`).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brand,
    required this.background,
    required this.surfaceRead,
    required this.readText,
    required this.muted,
    required this.skeleton,
    required this.errorText,
  });

  /// Brand teal from the brief (#0891B2). Used for accents only:
  /// the unread bar, the unread dot, the open-card border.
  final Color brand;
  final Color background;

  /// Background of a read card, so read items "fade back".
  final Color surfaceRead;

  /// Title colour of a read card (still passes 4.5:1).
  final Color readText;
  final Color muted;
  final Color skeleton;
  final Color errorText;

  static const light = AppColors(
    brand: Color(0xFF0891B2),
    background: Color(0xFFF3F8FA),
    surfaceRead: Color(0xFFF8FBFC),
    readText: Color(0xFF56707C),
    muted: Color(0xFF8AA0AA),
    skeleton: Color(0xFFE2EBEF),
    errorText: Color(0xFFC8323A),
  );

  static const dark = AppColors(
    brand: Color(0xFF22B8DA),
    background: Color(0xFF0B1A21),
    surfaceRead: Color(0xFF0F2129),
    readText: Color(0xFF8AA3AE),
    muted: Color(0xFF6F8A96),
    skeleton: Color(0xFF1A313B),
    errorText: Color(0xFFFF8A8E),
  );

  @override
  AppColors copyWith({
    Color? brand,
    Color? background,
    Color? surfaceRead,
    Color? readText,
    Color? muted,
    Color? skeleton,
    Color? errorText,
  }) {
    return AppColors(
      brand: brand ?? this.brand,
      background: background ?? this.background,
      surfaceRead: surfaceRead ?? this.surfaceRead,
      readText: readText ?? this.readText,
      muted: muted ?? this.muted,
      skeleton: skeleton ?? this.skeleton,
      errorText: errorText ?? this.errorText,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      brand: Color.lerp(brand, other.brand, t)!,
      background: Color.lerp(background, other.background, t)!,
      surfaceRead: Color.lerp(surfaceRead, other.surfaceRead, t)!,
      readText: Color.lerp(readText, other.readText, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      skeleton: Color.lerp(skeleton, other.skeleton, t)!,
      errorText: Color.lerp(errorText, other.errorText, t)!,
    );
  }
}
