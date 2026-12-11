import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../extentions/context_extention.dart';
import '../models/notice_item.dart';
import '../../../../core/theme/app_dimentions.dart';

/// One horizontal row: All / Unread (status) | Classes / Exams / General (category).
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.status,
    required this.category,
    required this.unreadCount,
    required this.onStatusChanged,
    required this.onCategoryChanged,
  });

  final StatusFilter status;
  final NoticeCategory? category;
  final int unreadCount;
  final ValueChanged<StatusFilter> onStatusChanged;

  /// Tapping the selected category again clears it (null).
  final ValueChanged<NoticeCategory?> onCategoryChanged;

  static String categoryLabel(NoticeCategory c) => switch (c) {
    NoticeCategory.classes => LocaleKeys.notices_filter_classes,
    NoticeCategory.exams => LocaleKeys.notices_filter_exams,
    NoticeCategory.general => LocaleKeys.notices_filter_general,
  }.tr();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.screenMargin,
          vertical: AppDimensions.paddingSmall,
        ),
        children: [
          _Chip(
            label: LocaleKeys.notices_filter_all.tr(),
            selected: status == StatusFilter.all,
            onTap: () => onStatusChanged(StatusFilter.all),
          ),
          SizedBox(width: AppDimensions.paddingSmall),
          _Chip(
            label: LocaleKeys.notices_filter_unread.tr(),
            selected: status == StatusFilter.unread,
            count: unreadCount,
            onTap: () => onStatusChanged(StatusFilter.unread),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingSmall,
            ),
            child: Center(
              child: Container(
                width: 1,
                height: 20,
                color: context.colors.outline,
              ),
            ),
          ),
          for (final c in NoticeCategory.values) ...[
            _Chip(
              label: categoryLabel(c),
              selected: category == c,
              onTap: () => onCategoryChanged(category == c ? null : c),
            ),
            SizedBox(width: AppDimensions.paddingSmall),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = selected ? colors.onPrimary : colors.onSurfaceVariant;
    final showCount = count != null && count! > 0;

    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? colors.primary : colors.surface,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? colors.primary : colors.outline),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected && count == null) ...[
                  Icon(Icons.check_rounded, size: 18, color: fg),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: context.text.labelLarge?.copyWith(
                    color: fg,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
                if (showCount) ...[
                  const SizedBox(width: 6),
                  Container(
                    constraints: const BoxConstraints(minWidth: 20),
                    height: 20,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected
                          ? colors.onPrimary
                          : colors.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      localizeDigits(context, '$count'),
                      style: context.text.labelSmall?.copyWith(
                        color: selected
                            ? colors.primary
                            : colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
