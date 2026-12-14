import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_repository.dart';
import '../widgets/notice_filter_bar.dart' show NoticeFilter;

part 'notices_provider.g.dart';

/// All notices. Loading, error and data come from AsyncValue.
@Riverpod(keepAlive: true)
class Notices extends _$Notices {
  /// Ids with a save in flight. Stops double taps sending two requests.
  final _saving = <String>{};

  bool isSaving(String id) => _saving.contains(id);

  NoticeRepository get _repo => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() async {
    final list = [...await _repo.getNotices()];
    list.sort((a, b) {
      if (a.isRead != b.isRead) return a.isRead ? 1 : -1;
      return b.publishedAt.compareTo(a.publishedAt);
    });
    return list;
  }

  /// Pull to refresh. Shows the loading skeleton until notices finish loading.
  Future<void> reload() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // The screen shows the error state.
    }
  }

  /// Optimistic: the notice turns read at once, then we save.
  /// Returns false if the save failed and the notice was rolled back.
  Future<bool> markRead(String id) async {
    final notice = state.value?.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead || _saving.contains(id)) return true;

    _saving.add(id);
    _setRead([id], true);
    try {
      await _repo.markRead(id);
      return true;
    } catch (_) {
      _setRead([id], false);
      return false;
    } finally {
      _saving.remove(id);
    }
  }

  Future<bool> markUnread(String id) async {
    if (_saving.contains(id)) return true;
    _saving.add(id);
    _setRead([id], false);
    try {
      await _repo.markUnread(id);
      return true;
    } catch (_) {
      _setRead([id], true);
      return false;
    } finally {
      _saving.remove(id);
    }
  }

  /// Returns the ids it marked (for Undo), or null if the save failed.
  Future<List<String>?> markAllRead() async {
    final ids = [
      for (final n in state.value ?? <Notice>[])
        if (!n.isRead) n.id,
    ];
    if (ids.isEmpty || _saving.contains('all')) return [];

    _saving.add('all');
    _setRead(ids, true);
    try {
      await _repo.markAllRead(ids);
      return ids;
    } catch (_) {
      _setRead(ids, false); // put back only the ones we changed
      return null;
    } finally {
      _saving.remove('all');
    }
  }

  void _setRead(List<String> ids, bool isRead) {
    final list = state.value;
    if (list == null) return;
    state = AsyncData([
      for (final n in list) ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
    ]);
  }
}

@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter value) => state = value;
}

@riverpod
class OpenNoticeId extends _$OpenNoticeId {
  @override
  String? build() => null;

  /// Toggles [id] open/closed and returns whether it is now open.
  bool toggle(String id) {
    final opening = state != id;
    state = opening ? id : null;
    return opening;
  }

  void clear() => state = null;
}

@riverpod
class FailedNoticeIds extends _$FailedNoticeIds {
  @override
  Set<String> build() => const {};

  void add(String id) => state = {...state, id};

  void remove(String id) {
    if (!state.contains(id)) return;
    state = {...state}..remove(id);
  }
}

@riverpod
int unreadCount(Ref ref) {
  final list = ref.watch(noticesProvider).value ?? [];
  return list.where((n) => !n.isRead).length;
}

/// The notices after the active single-select filter.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final list = ref.watch(noticesProvider).value ?? [];
  final filter = ref.watch(selectedFilterProvider);
  return switch (filter) {
    NoticeFilter.all => list,
    NoticeFilter.unread => list.where((n) => !n.isRead).toList(),
    NoticeFilter.classes =>
      list.where((n) => n.category == NoticeCategory.classes).toList(),
    NoticeFilter.exams =>
      list.where((n) => n.category == NoticeCategory.exams).toList(),
    NoticeFilter.general =>
      list.where((n) => n.category == NoticeCategory.general).toList(),
  };
}
