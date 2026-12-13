import 'package:assesment/core/theme/app_colours.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../domain/notice.dart';
import '../../../../core/theme/app_dimentions.dart';

///notice filters.
enum NoticeFilter { all, unread, classes, exams, general }

/// One horizontal row: All / Unread / Classes / Exams / General.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.filter,
    required this.unreadCount,
    required this.onChanged,
  });

  final NoticeFilter filter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onChanged;

  static String categoryLabel(NoticeCategory c) => switch (c) {
    NoticeCategory.classes => LocaleKeys.notices_filter_classes,
    NoticeCategory.exams => LocaleKeys.notices_filter_exams,
    NoticeCategory.general => LocaleKeys.notices_filter_general,
  }.tr();

  static String filterLabel(NoticeFilter f) => switch (f) {
    NoticeFilter.all => LocaleKeys.notices_filter_all,
    NoticeFilter.unread => LocaleKeys.notices_filter_unread,
    NoticeFilter.classes => LocaleKeys.notices_filter_classes,
    NoticeFilter.exams => LocaleKeys.notices_filter_exams,
    NoticeFilter.general => LocaleKeys.notices_filter_general,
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
          for (var i = 0; i < NoticeFilter.values.length; i++) ...[
            if (i > 0) SizedBox(width: AppDimensions.paddingSmall),
            _Chip(
              label: filterLabel(NoticeFilter.values[i]),
              selected: filter == NoticeFilter.values[i],
              count: NoticeFilter.values[i] == NoticeFilter.unread
                  ? unreadCount
                  : null,
              onTap: () => onChanged(NoticeFilter.values[i]),
            ),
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
    final fg = selected ? AppColors.background : AppColors.primary.withValues(alpha: .6);
    final showCount = count != null && count! > 0;

    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.primary : AppColors.background,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? AppColors.primary : AppColors.primary.withValues(alpha: .2)),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                          ? AppColors.background
                          : AppColors.primary.withValues(alpha: .4),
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
