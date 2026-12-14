import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/l10n_format.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/common/snackbars/app_snackbar.dart';
import '../../../../core/common/widgets/app_empty_widget.dart';
import '../../../../core/common/widgets/app_error_widget.dart';
import '../../../../core/theme/app_colours.dart';
import '../../../../core/theme/app_dimentions.dart';
import '../../domain/notice.dart';
import '../providers/notices_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_header.dart';
import '../widgets/notices_skeleton.dart';
import '../widgets/settings_sheet.dart';
import '../../../../core/theme/app_dimentions.dart';

/// The only screen. Notices open in place, there is no detail screen.
class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  // ------------------------------------------------------------- actions

  Future<void> _onCardTap(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final opening = ref.read(openNoticeIdProvider.notifier).toggle(notice.id);
    if (opening && !notice.isRead) {
      await _markRead(context, ref, notice.id);
    }
  }

  Future<void> _onCardSwipe(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final notifier = ref.read(noticesProvider.notifier);
    if (notifier.isSaving(notice.id)) return;

    if (notice.isRead) {
      await _markUnread(context, ref, notice.id, showUndo: true);
    } else {
      await _markRead(context, ref, notice.id, showUndo: true);
    }
  }

  Future<void> _markRead(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    String id, {
    bool showUndo = false,
  }) async {
    final failed = ref.read(failedNoticeIdsProvider.notifier);
    failed.remove(id);
    final ok = await ref.read(noticesProvider.notifier).markRead(id);
    if (ok || !context.mounted) return;
    if (!context.mounted) return;

    failed.add(id);
    _showSnack(
      context,
      LocaleKeys.notices_snackbar_markReadFailed.tr(),
      LocaleKeys.notices_snackbar_retry.tr(),
      () => _markRead(context, ref, id),
    );
    if (!ok) {
      failed.add(id);
      _showSnack(
        context,
        LocaleKeys.notices_snackbar_markReadFailed.tr(),
        LocaleKeys.notices_snackbar_retry.tr(),
        () => _markRead(context, ref, id, showUndo: showUndo),
      );
      return;
    }

    if (showUndo) {
      _showSnack(
        context,
        LocaleKeys.notices_card_markedAsRead.tr(),
        LocaleKeys.notices_snackbar_undo.tr(),
        () => _markUnread(context, ref, id),
      );
    }
  }

  Future<void> _markUnread(WidgetRef ref, String id) async {
    ref.read(openNoticeIdProvider.notifier).clear();
    await ref.read(noticesProvider.notifier).markUnread(id);
  Future<void> _markUnread(
    BuildContext context,
    WidgetRef ref,
    String id, {
    bool showUndo = false,
  }) async {
    if (ref.read(openNoticeIdProvider) == id) {
      ref.read(openNoticeIdProvider.notifier).clear();
    }
    final ok = await ref.read(noticesProvider.notifier).markUnread(id);
    if (!context.mounted) return;

    if (!ok) {
      _showSnack(
        context,
        LocaleKeys.notices_snackbar_markUnreadFailed.tr(),
        LocaleKeys.notices_snackbar_retry.tr(),
        () => _markUnread(context, ref, id, showUndo: showUndo),
      );
      return;
    }

    if (showUndo) {
      _showSnack(
        context,
        LocaleKeys.notices_snackbar_markedAsUnread.tr(),
        LocaleKeys.notices_snackbar_undo.tr(),
        () => _markRead(context, ref, id),
      );
    }
  }

  Future<void> _markAllRead(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(noticesProvider.notifier);
    final ids = await notifier.markAllRead();
    if (!context.mounted) return;

    if (ids == null) {
      _showSnack(
        context,
        LocaleKeys.notices_snackbar_markAllFailed.tr(),
        LocaleKeys.notices_snackbar_retry.tr(),
        () => _markAllRead(context, ref),
      );
    } else if (ids.isNotEmpty) {
      _showSnack(
        context,
        LocaleKeys.notices_snackbar_markedAllRead.tr(
          args: [localizeDigits(context, '${ids.length}')],
        ),
        LocaleKeys.notices_snackbar_undo.tr(),
        () {
          for (final id in ids) {
            notifier.markUnread(id);
          }
        },
      );
    }
  }

  void _showSnack(
    BuildContext context,
    String message,
    String action,
    VoidCallback onAction,
  ) {
    AppSnackbar.show(context, message, actionLabel: action, onAction: onAction);
  }

  // --------------------------------------------------------------- build

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesProvider);
    final unread = ref.watch(unreadCountProvider);

    // Show skeleton on initial load and whenever pull-to-refresh is loading.
    final isLoading = notices.isLoading;
    final hasError = notices.hasError && !isLoading;
    final list = notices.value ?? [];
    final hasList = !isLoading && !hasError && list.isNotEmpty;

    String subtitle;
    if (isLoading && !notices.hasValue) {
      subtitle = LocaleKeys.notices_subtitle_loading.tr();
    } else if (isLoading) {
      subtitle = LocaleKeys.notices_subtitle_refreshing.tr();
    } else if (hasError) {
      subtitle = LocaleKeys.notices_subtitle_couldNotRefresh.tr();
    } else if (hasList && unread == 0) {
      subtitle = LocaleKeys.notices_subtitle_allCaughtUp.tr();
    } else {
      subtitle = LocaleKeys.notices_subtitle_updated.tr();
    }

    Widget content;
    if (isLoading) {
      content = const Column(
        children: [
          FilterBarSkeleton(),
          Expanded(child: NoticesSkeleton()),
        ],
      );
    } else if (hasError) {
      content = _refreshable(ref, _errorView(ref));
    } else if (list.isEmpty) {
      content = _refreshable(ref, _emptyView(ref));
    } else {
      content = Column(
        children: [
          NoticeFilterBar(
            filter: ref.watch(selectedFilterProvider),
            unreadCount: unread,
            onChanged: ref.read(selectedFilterProvider.notifier).select,
          ),
          Expanded(child: _list(context, ref)),
        ],
      );
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NoticesHeader(
              unreadCount: hasList ? unread : 0,
              subtitle: subtitle,
              showMarkAllRead: isLoading || hasList,
              onMarkAllRead: hasList && unread > 0
                  ? () => _markAllRead(context, ref)
                  : null,
              onOpenSettings: () => showSettingsSheet(context),
            ),
            SizedBox(height: AppDimensions.paddingSmall),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }

  Widget _list(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(visibleNoticesProvider);
    if (visible.isEmpty) return _refreshable(ref, _caughtUpView(ref));

    final openId = ref.watch(openNoticeIdProvider);
    final failedIds = ref.watch(failedNoticeIdsProvider);

    return RefreshIndicator(
      onRefresh: ref.read(noticesProvider.notifier).reload,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          AppDimensions.screenMargin,
          AppDimensions.paddingMediumSmall,
          AppDimensions.screenMargin,
          AppDimensions.paddingXLarge * 2,
        ),
        itemCount: visible.length,
        separatorBuilder: (_, _) => SizedBox(height: AppDimensions.cardGap),
        itemBuilder: (context, i) {
        itemBuilder: (_, i) {
          final n = visible[i];
          return NoticeCard(
            key: ValueKey(n.id),
            notice: n,
            now: DateTime.now(),
            expanded: openId == n.id,
            saveFailed: failedIds.contains(n.id) && !n.isRead,
            onTap: () => _onCardTap(context, ref, n),
            onMarkUnread: () => _markUnread(ref, n.id),
          return Dismissible(
            key: ValueKey('notice_dismiss_${n.id}'),
            direction: DismissDirection.horizontal,
            confirmDismiss: (_) {
              unawaited(_onCardSwipe(context, ref, n));
              return Future.value(false);
            },
            background: _SwipeActionBackground(
              markAsRead: !n.isRead,
              alignment: Alignment.centerLeft,
            ),
            secondaryBackground: _SwipeActionBackground(
              markAsRead: !n.isRead,
              alignment: Alignment.centerRight,
            ),
            child: NoticeCard(
              key: ValueKey(n.id),
              notice: n,
              now: DateTime.now(),
              expanded: openId == n.id,
              saveFailed: failedIds.contains(n.id) && !n.isRead,
              onTap: () => _onCardTap(context, ref, n),
              onMarkUnread: () => _markUnread(context, ref, n.id),
            ),
          );
        },
      ),
    );
  }

  /// Lets pull to refresh work on the empty and error views too.
  Widget _refreshable(WidgetRef ref, Widget child) {
    return RefreshIndicator(
      onRefresh: ref.read(noticesProvider.notifier).reload,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: child),
          ),
        ],
      ),
    );
  }

  Widget _emptyView(WidgetRef ref) => AppEmptyWidget(
    icon: Icons.campaign_rounded,
    title: LocaleKeys.notices_empty_title.tr(),
    message: LocaleKeys.notices_empty_message.tr(),
    actionLabel: LocaleKeys.notices_empty_action.tr(),
    actionIcon: Icons.refresh_rounded,
    onAction: () => ref.invalidate(noticesProvider),
  );

  Widget _caughtUpView(WidgetRef ref) => AppEmptyWidget(
    icon: Icons.task_alt_rounded,
    sparkles: true,
    title: LocaleKeys.notices_caughtUp_title.tr(),
    message: LocaleKeys.notices_caughtUp_message.tr(),
    actionLabel: LocaleKeys.notices_caughtUp_action.tr(),
    actionIcon: Icons.inbox_outlined,
    onAction: () {
      ref.read(selectedFilterProvider.notifier).select(NoticeFilter.all);
    },
  );

  Widget _errorView(WidgetRef ref) => AppErrorWidget(
    title: LocaleKeys.notices_error_title.tr(),
    message: LocaleKeys.notices_error_message.tr(),
    retryLabel: LocaleKeys.notices_error_action.tr(),
    onRetry: () => ref.invalidate(noticesProvider),
  );
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.markAsRead,
    required this.alignment,
  });

  final bool markAsRead;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = colors.brightness == Brightness.dark;
    final bg = markAsRead
        ? AppColors.primary
        : (isDark ? const Color(0xFF1E3A47) : const Color(0xFFE2E8F0));
    final fg = markAsRead ? AppColors.background : colors.onSurface;
    final icon = markAsRead
        ? Icons.mark_email_read_rounded
        : Icons.mark_email_unread_rounded;
    final label = (markAsRead
            ? LocaleKeys.notices_card_markAsRead
            : LocaleKeys.notices_card_markAsUnread)
        .tr();
    final alignLeft = alignment == Alignment.centerLeft;

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (alignLeft) ...[
            Icon(icon, color: fg, size: 20),
            const SizedBox(width: 8),
          ],
          Text(
            label,
            style: context.text.labelLarge?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!alignLeft) ...[
            const SizedBox(width: 8),
            Icon(icon, color: fg, size: 20),
          ],
        ],
      ),
    );
  }
}
