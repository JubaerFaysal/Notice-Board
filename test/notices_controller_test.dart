import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/domain/notice_failure.dart';
import 'package:ten_minute_school/features/notices/domain/notice_repository.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';

class FakeRepository implements NoticeRepository {
  FakeRepository(this.notices);

  final List<Notice> notices;
  bool failSaves = false;
  Completer<void>? gate;
  int markReadCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async => notices;

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    await gate?.future;
    if (failSaves) throw const NoticeFailure(NoticeFailureType.server);
  }

  @override
  Future<int> markAllRead(Iterable<String> unreadIds) async {
    await gate?.future;
    if (failSaves) throw const NoticeFailure(NoticeFailureType.server);
    return unreadIds.length;
  }
}

Notice notice(
  String id, {
  required bool read,
  NoticeCategory category = NoticeCategory.general,
}) => Notice(
  id: id,
  category: category,
  titleEn: 'T$id',
  titleBn: 'T$id',
  bodyEn: 'B',
  bodyBn: 'B',
  publishedAt: DateTime(2026),
  isRead: read,
);

void main() {
  late FakeRepository repo;
  late ProviderContainer container;

  Future<void> setUpWith(List<Notice> notices) async {
    repo = FakeRepository(notices);
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    container.listen(unreadCountProvider, (_, _) {});
    container.listen(saveFailureProvider, (_, _) {});
    await container.read(noticesControllerProvider.future);
  }

  List<bool> reads() => container
      .read(noticesControllerProvider)
      .requireValue
      .map((n) => n.isRead)
      .toList();

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);

  test(
    'markRead is optimistic: count drops before the save finishes',
    () async {
      await setUpWith([notice('a', read: false), notice('b', read: false)]);
      repo.gate = Completer<void>();

      final saving = controller().markRead('a');
      expect(container.read(unreadCountProvider), 1);
      expect(reads(), [true, false]);

      repo.gate!.complete();
      await saving;
      expect(reads(), [true, false]);
      expect(container.read(saveFailureProvider), isNull);
    },
  );

  test('failed save rolls back the notice and emits an event', () async {
    await setUpWith([notice('a', read: false), notice('b', read: false)]);
    repo.failSaves = true;

    await controller().markRead('a');

    expect(reads(), [false, false]);
    expect(container.read(saveFailureProvider)?.forAll, isFalse);
    expect(container.read(unreadCountProvider), 2);
  });

  test('rollback does not undo a different notice that succeeded', () async {
    await setUpWith([notice('a', read: false), notice('b', read: false)]);
    repo.failSaves = true;
    await controller().markRead('a');
    repo.failSaves = false;
    await controller().markRead('b');
    expect(reads(), [false, true]);
  });

  test('double tap saves once', () async {
    await setUpWith([notice('a', read: false)]);
    repo.gate = Completer<void>();

    final first = controller().markRead('a');
    final second = controller().markRead('a');
    repo.gate!.complete();
    await Future.wait([first, second]);

    expect(repo.markReadCalls, 1);
  });

  test('already read notice is not saved again', () async {
    await setUpWith([notice('a', read: true)]);
    await controller().markRead('a');
    expect(repo.markReadCalls, 0);
  });

  test('markAllRead marks everything, then rolls back exactly those', () async {
    await setUpWith([
      notice('a', read: false),
      notice('b', read: true),
      notice('c', read: false),
    ]);
    repo.failSaves = true;

    final saving = controller().markAllRead();
    expect(reads(), [true, true, true]);
    expect(container.read(markAllInFlightProvider), isTrue);
    await saving;

    expect(reads(), [false, true, false]);
    expect(container.read(markAllInFlightProvider), isFalse);
    expect(container.read(saveFailureProvider)?.forAll, isTrue);
  });

  test('Retry from the failure event saves again', () async {
    await setUpWith([notice('a', read: false)]);
    repo.failSaves = true;
    await controller().markRead('a');
    expect(reads(), [false]);

    repo.failSaves = false;
    container.read(saveFailureProvider)!.retry();
    await Future<void>.delayed(Duration.zero);
    expect(reads(), [true]);
  });

  test(
    'Unread filter keeps a just-opened notice until the filter changes',
    () async {
      await setUpWith([notice('a', read: false), notice('b', read: false)]);

      container.listen(noticeFilterStateProvider, (_, _) {});
      container.listen(recentlyReadProvider, (_, _) {});
      container.listen(visibleNoticesProvider, (_, _) {});
      container
          .read(noticeFilterStateProvider.notifier)
          .select(NoticeFilter.unread);

      await controller().markRead('a');
      expect(
        container.read(visibleNoticesProvider).map((n) => n.id),
        containsAll(['a', 'b']),
      );

      container
          .read(noticeFilterStateProvider.notifier)
          .select(NoticeFilter.all);
      container
          .read(noticeFilterStateProvider.notifier)
          .select(NoticeFilter.unread);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), ['b']);
    },
  );

  test('category filter combines with the Unread filter', () async {
    await setUpWith([
      notice('a', read: false, category: NoticeCategory.exams),
      notice('b', read: true, category: NoticeCategory.exams),
      notice('c', read: false, category: NoticeCategory.classes),
    ]);
    container.listen(noticeFilterStateProvider, (_, _) {});
    container.listen(categoryFilterStateProvider, (_, _) {});
    container.listen(visibleNoticesProvider, (_, _) {});
    List<String> ids() =>
        container.read(visibleNoticesProvider).map((n) => n.id).toList();

    container
        .read(categoryFilterStateProvider.notifier)
        .select(NoticeCategory.exams);
    expect(ids(), unorderedEquals(['a', 'b']));

    container
        .read(noticeFilterStateProvider.notifier)
        .select(NoticeFilter.unread);
    expect(ids(), ['a']);

    container.read(categoryFilterStateProvider.notifier).select(null);
    expect(ids(), unorderedEquals(['a', 'c']));
  });
}
