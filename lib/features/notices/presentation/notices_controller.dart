import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/domain/notice_failure.dart';
import 'package:ten_minute_school/features/notices/domain/notice_repository.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  final _pending = <String>{};

  @override
  Future<List<Notice>> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();

  Future<void> markRead(String id) async {
    final notice = state.value?.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead || !_pending.add(id)) return;

    _setRead([id], true);
    ref.read(recentlyReadProvider.notifier).add(id);
    try {
      await ref.read(noticeRepositoryProvider).markRead(id);
    } on NoticeFailure {
      if (!ref.mounted) return;
      _setRead([id], false);
      ref
          .read(saveFailureProvider.notifier)
          .emit(SaveFailureEvent(forAll: false, retry: () => markRead(id)));
    } finally {
      _pending.remove(id);
    }
  }

  Future<void> markAllRead() async {
    final inFlight = ref.read(markAllInFlightProvider.notifier);
    if (ref.read(markAllInFlightProvider)) return;
    final ids = (state.value ?? const <Notice>[])
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toList();
    if (ids.isEmpty) return;

    inFlight.set(true);
    _setRead(ids, true);
    try {
      await ref.read(noticeRepositoryProvider).markAllRead(ids);
    } on NoticeFailure {
      if (!ref.mounted) return;
      _setRead(ids, false);
      ref
          .read(saveFailureProvider.notifier)
          .emit(SaveFailureEvent(forAll: true, retry: markAllRead));
    } finally {
      if (ref.mounted) inFlight.set(false);
    }
  }

  void _setRead(List<String> ids, bool value) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData([
      for (final n in current)
        ids.contains(n.id) ? n.copyWith(isRead: value) : n,
    ]);
  }
}
