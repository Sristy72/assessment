import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

abstract class NoticeRepository {
  Future<List<Notice>> getNotices();
  Future<void> markRead(String id);
  Future<void> markUnread(String id);
  Future<void> markAllRead(List<String> ids);
}

/// The real repository is plugged in from main.dart, so the presentation
/// layer only knows this interface and never imports the data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('Overridden in main.dart');
}
