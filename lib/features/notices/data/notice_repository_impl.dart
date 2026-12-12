import 'package:dio/dio.dart';
import 'package:ten_minute_school/features/notices/data/notice_dto.dart';
import 'package:ten_minute_school/features/notices/data/read_state_store.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/domain/notice_failure.dart';
import 'package:ten_minute_school/features/notices/domain/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this.dio, required this.store});

  final Dio dio;
  final ReadStateStore store;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) =>
      _guard(() async {
        final response = await dio.get<Map<String, dynamic>>(
          '/notices',
          queryParameters: unreadOnly ? {'filter': 'unread'} : null,
        );
        final dto = NoticesResponseDto.fromJson(response.data!);
        final serverTime = DateTime.parse(dto.serverTime);
        return dto.notices.map((n) => n.toDomain(serverTime)).toList();
      });

  @override
  Future<void> markRead(String id) => _guard(() async {
    await dio.post<void>('/notices/$id/read');

    await store.addAll([id]);
  });

  @override
  Future<int> markAllRead(Iterable<String> unreadIds) => _guard(() async {
    final response = await dio.post<Map<String, dynamic>>('/notices/read-all');
    await store.addAll(unreadIds);
    return response.data!['updated'] as int;
  });

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on DioException catch (e) {
      throw NoticeFailure(
        e.type == DioExceptionType.connectionError
            ? NoticeFailureType.offline
            : NoticeFailureType.server,
      );
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const NoticeFailure(NoticeFailureType.server);
    }
  }
}
