import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_constant.dart';
import '../../../core/debug/debug_flags.dart';
import '../../../core/network/constants/api_constant.dart';
import '../../../core/network/network_info.dart';
import 'read_store.dart';

/// A fake server. Dio sends every request here and it never goes online.
///
///   GET  /notices                 -> { server_time, notices: [...] }
///   GET  /notices?filter=unread   -> same shape, unread only
///   POST /notices/{id}/read       -> { id, is_read: true }
///   POST /notices/read-all        -> { updated: count }
///   POST /notices/{id}/unread     -> { id, is_read: false }  (extra, for Undo)
///
/// Read flags live in memory here, so the next GET returns the new state.
class MockNoticesApi extends Interceptor {
  MockNoticesApi(
    this._readStore, {
    this.loadDelay = AppConstants.mockLoadDelay,
    this.saveDelay = AppConstants.mockSaveDelay,
    this.checkInternet = true,
  });

  final ReadStore _readStore;

  /// The brief asks for a 5 second load so the skeleton is easy to see.
  final Duration loadDelay;
  final Duration saveDelay;

  /// Tests turn this off, they have no network.
  final bool checkInternet;

  String _serverTime = '';
  List<Map<String, dynamic>>? _notices;

  /// Loads the JSON file once. Notices already saved as read stay read.
  Future<List<Map<String, dynamic>>> _db() async {
    if (_notices != null) return _notices!;
    final text = await rootBundle.loadString('assets/mock/notices.json');
    final json = jsonDecode(text) as Map<String, dynamic>;
    final savedIds = _readStore.readIds();
    _serverTime = json['server_time'] as String;
    _notices = [
      for (final n in json['notices'] as List)
        {
          ...n as Map<String, dynamic>,
          if (savedIds.contains(n['id'])) 'is_read': true,
        },
    ];
    return _notices!;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(isLoad ? loadDelay : saveDelay);

    // The brief tests the error state by turning off the internet.
    if (checkInternet && !await NetworkInfo.isConnected()) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
        ),
      );
    }


    if (isLoad && DebugFlags.failNextLoad) {
      DebugFlags.failNextLoad = false;
      return handler.reject(_serverError(options));
    }
    if (!isLoad && DebugFlags.failNextSave) {
      DebugFlags.failNextSave = false;
      return handler.reject(_serverError(options));
    }

    final notices = await _db();
    final path = options.path;

    if (isLoad && path == ApiConstants.notices) {
      var list = notices;
      if (DebugFlags.emptyResponse) {
        list = [];
      } else if (options.queryParameters['filter'] == 'unread') {
        list = notices.where((n) => n['is_read'] == false).toList();
      }
      return handler.resolve(
        _ok(options, {'server_time': _serverTime, 'notices': list}),
      );
    }

    if (path == ApiConstants.readAll) {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] == false) updated++;
        n['is_read'] = true;
      }
      return handler.resolve(_ok(options, {'updated': updated}));
    }

    final match = RegExp(r'^/notices/(\w+)/(read|unread)$').firstMatch(path);
    if (match != null) {
      final id = match.group(1)!;
      final isRead = match.group(2) == 'read';
      for (final n in notices) {
        if (n['id'] == id) n['is_read'] = isRead;
      }
      return handler.resolve(_ok(options, {'id': id, 'is_read': isRead}));
    }

    handler.reject(
      DioException(
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 404),
        type: DioExceptionType.badResponse,
      ),
    );
  }

  Response<dynamic> _ok(RequestOptions options, Object data) =>
      Response(requestOptions: options, statusCode: 200, data: data);

  DioException _serverError(RequestOptions options) => DioException(
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: 500),
    type: DioExceptionType.badResponse,
  );
}
