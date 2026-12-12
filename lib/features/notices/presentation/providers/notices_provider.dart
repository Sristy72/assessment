import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/debug/debug_flags.dart';
import '../models/notice_item.dart';
import '../sample/sample_notices.dart';

part 'notices_provider.g.dart';

/// All notices. Loading, error and data come from AsyncValue.
///
/// Commit 2 works on the sample notices with fake delays. Commit 3 swaps
/// `_load` and `_save` for the repository and the mock API.
@Riverpod(keepAlive: true)
class Notices extends _$Notices {
  /// Ids with a save in flight. Stops double taps sending two requests.
  final _saving = <String>{};

  @override
  Future<List<NoticeItem>> build() async {
    final list = await _load();
    list.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    return list;
  }

  /// Pull to refresh. Keeps the list on screen while it loads.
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
      await _save();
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
      await _save();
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
      for (final n in state.value ?? <NoticeItem>[])
        if (!n.isRead) n.id,
    ];
    if (ids.isEmpty || _saving.contains('all')) return [];

    _saving.add('all');
    _setRead(ids, true);
    try {
      await _save();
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

  // ---- Temporary until commit 3 (data layer) ----

  Future<List<NoticeItem>> _load() async {
    await Future<void>.delayed(const Duration(seconds: 5));
    if (DebugFlags.failNextLoad) {
      DebugFlags.failNextLoad = false;
      throw Exception('load failed');
    }
    if (DebugFlags.emptyResponse) return [];
    return [...sampleNotices];
  }

  Future<void> _save() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (DebugFlags.failNextSave) {
      DebugFlags.failNextSave = false;
      throw Exception('save failed');
    }
  }
}

@riverpod
class SelectedStatus extends _$SelectedStatus {
  @override
  StatusFilter build() => StatusFilter.all;

  void select(StatusFilter value) => state = value;
}

@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  NoticeCategory? build() => null;

  /// null means "any category".
  void select(NoticeCategory? category) => state = category;
}

@riverpod
int unreadCount(Ref ref) {
  final list = ref.watch(noticesProvider).value ?? [];
  return list.where((n) => !n.isRead).length;
}

/// The notices after the All / Unread and category filters.
@riverpod
List<NoticeItem> visibleNotices(Ref ref) {
  final list = ref.watch(noticesProvider).value ?? [];
  final status = ref.watch(selectedStatusProvider);
  final category = ref.watch(selectedCategoryProvider);
  return list
      .where((n) => status == StatusFilter.all || !n.isRead)
      .where((n) => category == null || n.category == category)
      .toList();
}
