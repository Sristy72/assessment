import 'package:assesment/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../theme/app_dimentions.dart';

/// A placeholder block rendered inside [SkeletonPulse] while content loads.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, this.width, required this.height, this.radius});

  final double? width;
  final double height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.skeleton,
        borderRadius: BorderRadius.circular(
          radius ?? AppDimensions.radiusXSmall,
        ),
      ),
    );
  }
}

/// Applies a shimmer animation (via the `shimmer` package) over skeleton boxes.
class SkeletonPulse extends StatelessWidget {
  const SkeletonPulse({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final baseColor = isDark
        ? Color.lerp(theme.colorScheme.surface, theme.colorScheme.onSurface, 0.12)!
        : AppColors.skeleton;
    final highlightColor = isDark
        ? Color.lerp(theme.colorScheme.surface, theme.colorScheme.onSurface, 0.24)!
        : const Color(0xFFF7FCFE);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: child,
    );
  }
}
