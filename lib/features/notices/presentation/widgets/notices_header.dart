import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/app_dimentions.dart';
import '../../../../extentions/context_extention.dart';

/// "Notices" title with the unread count badge, the subtitle line,
/// the "Mark all read" button and the settings button.
class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.unreadCount,
    required this.subtitle,
    required this.onOpenSettings,
    this.onMarkAllRead,
    this.showMarkAllRead = true,
  });

  final int unreadCount;
  final String subtitle;
  final VoidCallback onOpenSettings;

  /// Null disables the button (nothing unread, loading, or a save running).
  final VoidCallback? onMarkAllRead;
  final bool showMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.headerMargin,
        AppDimensions.paddingSmall,
        AppDimensions.headerMargin,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        LocaleKeys.notices_title.tr(),
                        style: context.text.headlineSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: AppDimensions.paddingSmall + 2),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 150),
                      transitionBuilder: (child, animation) => ScaleTransition(
                        scale: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                      child: unreadCount > 0
                          ? _CountBadge(
                              key: ValueKey(unreadCount),
                              count: unreadCount,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.paddingSmall),
              if (showMarkAllRead) ...[
                FilledButton.tonalIcon(
                  onPressed: onMarkAllRead,
                  icon: const Icon(Icons.done_all_rounded, size: 18),
                  label: Text(LocaleKeys.notices_markAllRead.tr()),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingMediumSmall,
                    ),
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    disabledBackgroundColor: colors.surfaceContainerHighest,
                    disabledForegroundColor: context.appColors.muted,
                    textStyle: context.text.labelLarge,
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                ),
                SizedBox(width: AppDimensions.paddingXSmall + 2),
              ],
              _SettingsButton(onPressed: onOpenSettings),
            ],
          ),
          Text(
            subtitle,
            style: context.text.bodySmall?.copyWith(
              fontSize: 13,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      label: LocaleKeys.notices_unreadBadge.tr(args: ['$count']),
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 24),
        height: 24,
        padding: const EdgeInsets.symmetric(horizontal: 7),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          localizeDigits(context, '$count'),
          style: context.text.labelSmall?.copyWith(
            fontSize: 13,
            color: colors.onPrimary,
          ),
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return IconButton(
      tooltip: LocaleKeys.notices_settings.tr(),
      onPressed: onPressed,
      icon: const Icon(Icons.tune_rounded, size: 22),
      style: IconButton.styleFrom(
        fixedSize: const Size(40, 40),
        minimumSize: const Size(40, 40),
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurfaceVariant,
        side: BorderSide(color: colors.outlineVariant),
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    );
  }
}
