import '../../../core/network/api_client.dart';
import '../../../core/network/constants/api_constant.dart';
import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'read_store.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._api, this._readStore);

  final ApiClient _api;
  final ReadStore _readStore;

  @override
  Future<List<Notice>> getNotices() async {
    final response = await _api.get(ApiConstants.notices);
    final data = response.data as Map<String, dynamic>;
    final savedIds = _readStore.readIds();
    return [
      for (final json in data['notices'] as List)
        _toNotice(json as Map<String, dynamic>, savedIds),
    ];
  }

  // read notices save in the local storage so after restarting the app it shows.

  @override
  Future<void> markRead(String id) async {
    await _api.post(ApiConstants.markRead(id));
    await _readStore.add([id]);
  }

  @override
  Future<void> markUnread(String id) async {
    await _api.post(ApiConstants.markUnread(id));
    await _readStore.remove(id);
  }

  @override
  Future<void> markAllRead(List<String> ids) async {
    await _api.post(ApiConstants.readAll);
    await _readStore.add(ids);
  }

  /// The mock only gives a time ("09:45:00"), so the notice is dated today.
  Notice _toNotice(Map<String, dynamic> json, Set<String> savedIds) {
    final time = (json['published_at'] as String).split(':');
    final today = DateTime.now();
    final id = json['id'] as String;
    return Notice(
      id: id,
      category: NoticeCategory.values.byName(json['category'] as String),
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String,
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String,
      publishedAt: DateTime(
        today.year,
        today.month,
        today.day,
        int.parse(time[0]),
        int.parse(time[1]),
      ),
      isRead: json['is_read'] as bool || savedIds.contains(id),
      link: json['link'] as String?,
    );
  }
}
