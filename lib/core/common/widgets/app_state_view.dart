import 'package:assesment/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import '../../../extentions/context_extention.dart';
import '../../extentions/context_extention.dart';
import '../../theme/app_dimentions.dart';

enum StateTone { primary, error }

/// Centered illustration, title, message and one action.
/// Used for the empty, "all caught up" and error states.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.actionIcon,
    required this.onAction,
    this.tone = StateTone.primary,
    this.filledAction = false,
    this.sparkles = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onAction;
  final StateTone tone;

  /// Filled button for the main way out (Retry). Outlined otherwise.
  final bool filledAction;

  /// Small dots around the illustration ("You're all caught up").
  final bool sparkles;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isError = tone == StateTone.error;
    final circle = isError ? colors.errorContainer : colors.primaryContainer;
    final iconColor = isError ? colors.error : colors.primary;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: circle,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, size: 56, color: iconColor),
                ),
                if (sparkles) ...[
                  _Dot(
                    left: 10,
                    top: 20,
                    size: 10,
                    color:AppColors.primary,
                  ),
                  _Dot(
                    right: 6,
                    top: 34,
                    size: 7,
                    color: AppColors.primary.withValues(alpha: 0.6),
                  ),
                  _Dot(
                    right: 22,
                    bottom: 8,
                    size: 8,
                    color: AppColors.primary.withValues(alpha: 0.8),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: AppDimensions.paddingLarge),
          Text(
            title,
            style: context.text.titleLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppDimensions.paddingSmall),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 290),
            child: Text(
              message,
              style: context.text.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: AppDimensions.paddingLarge),
          if (filledAction)
            FilledButton.icon(
              onPressed: onAction,
              icon: Icon(actionIcon, size: 20),
              label: Text(actionLabel),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 48),
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingLarge,
                ),
                textStyle: context.text.labelLarge?.copyWith(fontSize: 15),
              ),
            )
          else
            OutlinedButton.icon(
              onPressed: onAction,
              icon: Icon(actionIcon, size: 20),
              label: Text(actionLabel),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMediumLarge,
                ),
                backgroundColor: colors.surface,
                side: BorderSide(color: colors.outline),
                textStyle: context.text.labelLarge?.copyWith(fontSize: 14.5),
              ),
            ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    this.left,
    this.top,
    this.right,
    this.bottom,
    required this.size,
    required this.color,
  });

  final double? left;
  final double? top;
  final double? right;
  final double? bottom;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
