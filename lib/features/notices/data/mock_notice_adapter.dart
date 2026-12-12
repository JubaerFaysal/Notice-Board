import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ten_minute_school/features/notices/data/read_state_store.dart';

class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this.loadAsset,
    required this.store,
    required this.isOnline,
    required this.consumeFailNextLoad,
    required this.consumeFailNextSave,
    required this.isForceEmpty,
    required this.latency,
  });

  final Future<String> Function() loadAsset;
  final ReadStateStore store;
  final Future<bool> Function() isOnline;
  final bool Function() consumeFailNextLoad;
  final bool Function() consumeFailNextSave;
  final bool Function() isForceEmpty;
  final Duration latency;

  List<Map<String, dynamic>>? _notices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(latency);

    if (!await isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }

    final isGet = options.method == 'GET';
    if (isGet ? consumeFailNextLoad() : consumeFailNextSave()) {
      return _json({'error': 'debug_failure'}, 500);
    }

    final notices = await _load();
    final path = options.uri.path;

    if (isGet && path == '/notices') {
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';

      final visible = isForceEmpty()
          ? <Map<String, dynamic>>[]
          : notices.where((n) => !unreadOnly || n['is_read'] == false).toList();
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        'notices': visible,
      });
    }

    if (!isGet && path == '/notices/read-all') {
      final unread = notices.where((n) => n['is_read'] == false).toList();
      for (final n in unread) {
        n['is_read'] = true;
      }
      return _json({'updated': unread.length});
    }

    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (!isGet && readMatch != null) {
      final id = readMatch.group(1);
      final notice = notices.where((n) => n['id'] == id).firstOrNull;
      if (notice == null) return _json({'error': 'not_found'}, 404);
      notice['is_read'] = true;
      return _json({'id': id, 'is_read': true});
    }

    return _json({'error': 'not_found'}, 404);
  }

  Future<List<Map<String, dynamic>>> _load() async {
    if (_notices != null) return _notices!;
    final raw = jsonDecode(await loadAsset()) as Map<String, dynamic>;
    final list = (raw['notices'] as List).cast<Map<String, dynamic>>();
    final savedReadIds = store.readIds();
    for (final n in list) {
      if (savedReadIds.contains(n['id'])) n['is_read'] = true;
    }
    return _notices = list;
  }

  ResponseBody _json(Object body, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}
