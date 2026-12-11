import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../extentions/context_extention.dart';
import '../models/notice_item.dart';
import 'notice_filter_bar.dart';
import '../../../../core/theme/app_dimentions.dart';

/// One notice. Collapsed it shows title and meta. Tapped, it expands in place
/// to show the full text (there is no detail screen).
///
/// Unread is shown five ways, so it never depends on colour alone:
/// a "New" text label, a bold title, a left bar, a filled icon and elevation.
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

  final NoticeItem notice;

  /// "Now" used for the "30 min ago" label (the mock server_time).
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
    final colors = context.colors;
    final app = context.appColors;
    final locale = context.locale;

    final unread = !notice.isRead;
    final emphasised = unread || expanded;
    final title = notice.title(locale);
    final time = noticeTimeLabel(context, notice.publishedAt, now);
    final category = NoticeFilterBar.categoryLabel(notice.category);
    final radius = BorderRadius.circular(AppDimensions.radiusLarge);

    final border = expanded
        ? Border.all(color: app.brand, width: 1.5)
        : Border.all(color: colors.outlineVariant);

    return Semantics(
      button: true,
      expanded: expanded,
      label:
          (unread
                  ? LocaleKeys.notices_card_semanticsUnread
                  : LocaleKeys.notices_card_semanticsRead)
              .tr(args: [title, time, category]),
      excludeSemantics: !expanded,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: emphasised ? colors.surface : app.surfaceRead,
          borderRadius: radius,
          border: border,
          boxShadow: emphasised
              ? [
                  BoxShadow(
                    color: colors.shadow.withValues(alpha: 0.05),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                  BoxShadow(
                    color: app.brand.withValues(alpha: expanded ? 0.10 : 0.08),
                    blurRadius: expanded ? 22 : 14,
                    offset: Offset(0, expanded ? 8 : 4),
                  ),
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: Stack(
                children: [
                  if (emphasised)
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: AppDimensions.unreadBar,
                        color: app.brand,
                      ),
                    ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: Column(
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

  final NoticeItem notice;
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
    final app = context.appColors;
    final unread = !notice.isRead;
    final emphasised = unread || expanded;

    final metaColor = emphasised ? colors.onSurfaceVariant : app.muted;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.paddingMedium,
        14,
        14,
        expanded ? 10 : 14,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppDimensions.categoryTile,
            height: AppDimensions.categoryTile,
            decoration: BoxDecoration(
              color: emphasised
                  ? colors.primaryContainer
                  : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              icon,
              size: 24,
              color: emphasised ? colors.primary : app.muted,
            ),
          ),
          SizedBox(width: AppDimensions.paddingMediumSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 250),
                  style: context.text.titleMedium!.copyWith(
                    fontWeight: emphasised ? FontWeight.w700 : FontWeight.w500,
                    color: emphasised ? colors.onSurface : app.readText,
                  ),
                  child: Text(title),
                ),
                const SizedBox(height: 2),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      time,
                      style: context.text.bodySmall?.copyWith(color: metaColor),
                    ),
                    Container(
                      width: 3,
                      height: 3,
                      decoration: BoxDecoration(
                        color: metaColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Text(
                      category,
                      style: context.text.bodySmall?.copyWith(color: metaColor),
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

  final NoticeItem notice;
  final bool saveFailed;
  final VoidCallback? onMarkUnread;
  final VoidCallback? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final app = context.appColors;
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
          Text(notice.body(context.locale), style: context.text.bodyMedium),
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
                    color: app.errorText,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      LocaleKeys.notices_card_notSaved.tr(),
                      style: context.text.bodySmall?.copyWith(
                        color: app.errorText,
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
    final colors = context.colors;
    return Container(
      height: 24,
      padding: const EdgeInsets.only(left: 8, right: 9),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: context.appColors.brand,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            LocaleKeys.notices_card_newLabel.tr(),
            style: context.text.labelSmall?.copyWith(
              color: colors.onPrimaryContainer,
            ),
          ),
        ],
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
    final fg = highlighted ? colors.primary : colors.onSurfaceVariant;
    return Material(
      color: highlighted ? colors.primaryContainer : colors.surface,
      shape: StadiumBorder(
        side: BorderSide(
          color: highlighted ? colors.primaryContainer : colors.outline,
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
              Icon(Icons.link_rounded, size: 16, color: fg),
              const SizedBox(width: 5),
              Text(
                LocaleKeys.notices_card_openLink.tr(),
                style: context.text.labelSmall?.copyWith(
                  color: fg,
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
