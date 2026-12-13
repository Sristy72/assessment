import 'package:assesment/core/theme/app_colours.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../domain/notice.dart';
import 'notice_filter_bar.dart';
import '../../../../core/theme/app_dimentions.dart';

/// One notice. Collapsed it shows title and meta. Tapped, it expands in place
/// to show the full text.

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.now,
    required this.expanded,
    required this.onTap,
    this.saveFailed = false,
    this.onMarkUnread,
    this.onOpenLink,
  });

  final Notice notice;

  final DateTime now;
  final bool expanded;
  final VoidCallback onTap;

  /// The last mark-as-read for this notice failed and was rolled back.
  final bool saveFailed;
  final VoidCallback? onMarkUnread;
  final VoidCallback? onOpenLink;

  static IconData _icon(NoticeCategory c, {required bool filled}) =>
      switch (c) {
        NoticeCategory.classes =>
          filled ? Icons.school_rounded : Icons.school_outlined,
        NoticeCategory.exams =>
          filled ? Icons.quiz_rounded : Icons.quiz_outlined,
        NoticeCategory.general =>
          filled ? Icons.campaign_rounded : Icons.campaign_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    final unread = !notice.isRead;
    final emphasised = unread || expanded;
    final title = notice.title(locale.languageCode);
    final time = noticeTimeLabel(context, notice.publishedAt, now);
    final category = NoticeFilterBar.categoryLabel(notice.category);
    final radius = BorderRadius.circular(AppDimensions.radiusLarge);

    return Semantics(
      button: true,
      expanded: expanded,
      label:
          (unread
                  ? LocaleKeys.notices_card_semanticsUnread
                  : LocaleKeys.notices_card_semanticsRead)
              .tr(args: [title, time, category]),
      excludeSemantics: !expanded,
      child: Container(
        decoration: BoxDecoration(
          color: emphasised ? AppColors.background : AppColors.background,
          borderRadius: radius,
          border: Border.all(
            color: unread
                ? AppColors.primary.withValues(alpha: .4)
                : AppColors.border,
            width: unread ? 1 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Summary(
                        notice: notice,
                        title: title,
                        time: time,
                        category: category,
                        expanded: expanded,
                        saveFailed: saveFailed,
                        onOpenLink: onOpenLink,
                        icon: _icon(notice.category, filled: emphasised),
                      ),
                      if (expanded)
                        _Details(
                          notice: notice,
                          saveFailed: saveFailed,
                          onMarkUnread: onMarkUnread,
                          onOpenLink: onOpenLink,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.notice,
    required this.title,
    required this.time,
    required this.category,
    required this.expanded,
    required this.saveFailed,
    required this.icon,
    this.onOpenLink,
  });

  final Notice notice;
  final String title;
  final String time;
  final String category;
  final bool expanded;
  final bool saveFailed;
  final IconData icon;
  final VoidCallback? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final unread = !notice.isRead;
    final emphasised = unread || expanded;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.paddingMedium,
        14,
        14,
        expanded ? 10 : 14,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppDimensions.categoryTile,
            height: AppDimensions.categoryTile,
            decoration: BoxDecoration(
              color: emphasised
                  ? AppColors.primary.withValues(alpha: .2)
                  : AppColors.primary.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              icon,
              size: 24,
              color: emphasised
                  ? AppColors.muted.withValues(alpha: .7)
                  : AppColors.muted.withValues(alpha: .4),
            ),
          ),
          SizedBox(width: AppDimensions.paddingMediumSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.text.titleMedium!.copyWith(
                    fontWeight: emphasised ? FontWeight.w700 : FontWeight.w500,
                    color: emphasised
                        ? AppColors.muted
                        : AppColors.muted.withValues(alpha: .4),
                  ),
                ),
                const SizedBox(height: 2),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      time,
                      style: context.text.bodySmall?.copyWith(
                        color: emphasised
                            ? AppColors.muted
                            : AppColors.muted.withValues(alpha: .4),
                      ),
                    ),
                    Container(
                      width: 3,
                      height: 3,
                      decoration: BoxDecoration(
                        color: emphasised
                            ? AppColors.muted
                            : AppColors.muted.withValues(alpha: .4),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Text(
                      category,
                      style: context.text.bodySmall?.copyWith(
                        color: emphasised
                            ? AppColors.muted
                            : AppColors.muted.withValues(alpha: .4),
                      ),
                    ),
                  ],
                ),
                if (notice.hasLink && !expanded) ...[
                  SizedBox(height: AppDimensions.paddingSmall),
                  LinkChip(highlighted: unread, onTap: onOpenLink),
                ],
              ],
            ),
          ),
          SizedBox(width: AppDimensions.paddingSmall),
          if (unread && (!expanded || saveFailed)) const _NewLabel(),
          if (expanded) ...[
            SizedBox(width: AppDimensions.paddingSmall),
            Icon(Icons.expand_less_rounded, color: colors.onSurfaceVariant),
          ],
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({
    required this.notice,
    required this.saveFailed,
    this.onMarkUnread,
    this.onOpenLink,
  });

  final Notice notice;
  final bool saveFailed;
  final VoidCallback? onMarkUnread;
  final VoidCallback? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // Text lines up with the title: tile (44) + gap (12) + left padding (16).
    final indent =
        AppDimensions.paddingMedium +
        AppDimensions.categoryTile +
        AppDimensions.paddingMediumSmall;

    return Padding(
      padding: EdgeInsets.fromLTRB(indent, 0, 14, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notice.body(context.locale.languageCode),
            style: context.text.bodyMedium,
          ),
          if (notice.hasLink) ...[
            SizedBox(height: AppDimensions.paddingSmall),
            LinkChip(highlighted: true, onTap: onOpenLink),
          ],
          SizedBox(height: AppDimensions.paddingMediumSmall),
          const Divider(),
          SizedBox(
            height: 44,
            child: Row(
              children: [
                if (saveFailed) ...[
                  Icon(
                    Icons.error_outline_rounded,
                    size: 18,
                    color: AppColors.error,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      LocaleKeys.notices_card_notSaved.tr(),
                      style: context.text.bodySmall?.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ] else ...[
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      LocaleKeys.notices_card_markedAsRead.tr(),
                      style: context.text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onMarkUnread,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingSmall,
                      ),
                      textStyle: context.text.labelLarge?.copyWith(
                        fontSize: 13,
                      ),
                    ),
                    child: Text(LocaleKeys.notices_card_markAsUnread.tr()),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        LocaleKeys.notices_card_newLabel.tr(),
        style: context.text.labelSmall?.copyWith(color: AppColors.primary),
      ),
    );
  }
}

/// "Open link" attachment chip (bonus), shown when a notice has a link.
class LinkChip extends StatelessWidget {
  const LinkChip({super.key, required this.highlighted, this.onTap});

  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = colors.brightness == Brightness.dark;
    return Material(
      color: isDark
          ? AppColors.background
          : (highlighted ? colors.primaryContainer : colors.surface),
      shape: StadiumBorder(
        side: BorderSide(
          color: highlighted
              ? AppColors.primary.withValues(alpha: .6)
              : AppColors.primary.withValues(alpha: .2),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 10, 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.link_rounded,
                size: 16,
                color: highlighted
                    ? AppColors.muted
                    : AppColors.muted.withValues(alpha: .4),
              ),
              const SizedBox(width: 5),
              Text(
                LocaleKeys.notices_card_openLink.tr(),
                style: context.text.labelSmall?.copyWith(
                  color: highlighted
                      ? AppColors.muted
                      : AppColors.muted.withValues(alpha: .4),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
