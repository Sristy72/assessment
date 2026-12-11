import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/theme_mode_notifier.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../models/notice_item.dart';
import '../sample/sample_notices.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_header.dart';
import '../widgets/settings_sheet.dart';
import '../../../../core/theme/app_dimentions.dart';

class NoticeScreen extends StatefulWidget {
  const NoticeScreen({super.key});

  @override
  State<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends State<NoticeScreen> {
  StatusFilter _status = StatusFilter.all;
  NoticeCategory? _category;
  String? _openId;

  List<NoticeItem> get _visible =>
      sampleNotices
          .where((n) => _status == StatusFilter.all || !n.isRead)
          .where((n) => _category == null || n.category == _category)
          .toList()
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

  int get _unreadCount => sampleNotices.where((n) => !n.isRead).length;

  void _openSettings() {
    showSettingsSheet(
      context,
      themeMode: themeModeNotifier.value,
      onThemeModeChanged: (mode) => themeModeNotifier.value = mode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NoticesHeader(
              unreadCount: _unreadCount,
              subtitle: LocaleKeys.notices_subtitle_updated.tr(),
              onMarkAllRead: () {},
              onOpenSettings: _openSettings,
            ),
            SizedBox(height: AppDimensions.paddingSmall),
            NoticeFilterBar(
              status: _status,
              category: _category,
              unreadCount: _unreadCount,
              onStatusChanged: (v) => setState(() => _status = v),
              onCategoryChanged: (v) => setState(() => _category = v),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.screenMargin,
                  AppDimensions.paddingMediumSmall,
                  AppDimensions.screenMargin,
                  AppDimensions.paddingXLarge * 2,
                ),
                itemCount: visible.length,
                separatorBuilder: (_, _) =>
                    SizedBox(height: AppDimensions.cardGap),
                itemBuilder: (context, i) {
                  final n = visible[i];
                  return NoticeCard(
                    key: ValueKey(n.id),
                    notice: n,
                    now: sampleNow,
                    expanded: _openId == n.id,
                    onTap: () =>
                        setState(() => _openId = _openId == n.id ? null : n.id),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
