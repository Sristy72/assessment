import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/common/widgets/app_skeleton.dart';
import '../../../../core/theme/app_dimentions.dart';

/// Placeholder chips and cards shaped like the real ones, shown while loading.
class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({super.key});

  static const _titleWidths = [0.78, 0.62, 0.88, 0.70, 0.56, 0.82, 0.66];

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.screenMargin,
        AppDimensions.paddingMediumSmall,
        AppDimensions.screenMargin,
        AppDimensions.paddingLarge,
      ),
      children: [
        for (final w in _titleWidths) ...[
          _SkeletonCard(titleFactor: w),
          SizedBox(height: AppDimensions.cardGap),
        ],
      ],
    );
  }
}

/// Grey pills in place of the filter chips while loading.
class FilterBarSkeleton extends StatelessWidget {
  const FilterBarSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonPulse(
      child: SizedBox(
        height: 52,
        child: ListView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.screenMargin,
            vertical: AppDimensions.paddingSmall,
          ),
          children: [
            for (final w in [52.0, 96.0, 84.0, 70.0, 84.0]) ...[
              SkeletonBox(width: w, height: 36, radius: 18),
              SizedBox(width: AppDimensions.paddingSmall),
            ],
          ],
        ),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.titleFactor});

  final double titleFactor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      height: 76,
      padding: EdgeInsets.fromLTRB(AppDimensions.paddingMedium, 14, 14, 14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: SkeletonPulse(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(
              width: AppDimensions.categoryTile,
              height: AppDimensions.categoryTile,
              radius: AppDimensions.radiusMedium,
            ),
            SizedBox(width: AppDimensions.paddingMediumSmall),
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 3),
                    SkeletonBox(width: c.maxWidth * titleFactor, height: 14),
                    const SizedBox(height: 9),
                    SkeletonBox(width: c.maxWidth * 0.4, height: 11),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
