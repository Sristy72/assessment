class ApiConstants {
  ApiConstants._();

  /// There is no real server. Every request is answered by MockNoticesApi
  /// (features/notices/data/mock_notices_api.dart).
  static const String baseUrl = 'https://mock.notices.api';

  // notices
  static const String notices = '/notices';
  static const String readAll = '/notices/read-all';
  static String markRead(String id) => '/notices/$id/read';
  static String markUnread(String id) => '/notices/$id/unread';
}
