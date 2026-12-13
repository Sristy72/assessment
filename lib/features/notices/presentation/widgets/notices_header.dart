import 'package:assesment/core/theme/app_colours.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/app_dimentions.dart';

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
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.paddingSmall),
              if (showMarkAllRead) ...[
                TextButton(
                  onPressed: onMarkAllRead,
                  child: Text(LocaleKeys.notices_markAllRead.tr(), style: TextStyle(color: AppColors.primary),),
                ),
                SizedBox(width: AppDimensions.paddingXSmall + 2),
              ],
              _SettingsButton(onPressed: onOpenSettings),
            ],
          ),
        ],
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
