import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';

part 'notice_repository.g.dart';

abstract class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markRead(String id);

  Future<int> markAllRead(Iterable<String> unreadIds);
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();
