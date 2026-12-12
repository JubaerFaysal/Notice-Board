import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';

part 'notice_filter.g.dart';

enum NoticeFilter { all, unread }

@riverpod
class NoticeFilterState extends _$NoticeFilterState {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) {
    ref.read(recentlyReadProvider.notifier).clear();
    state = filter;
  }
}

@riverpod
class CategoryFilterState extends _$CategoryFilterState {
  @override
  NoticeCategory? build() => null;

  void select(NoticeCategory? category) {
    ref.read(recentlyReadProvider.notifier).clear();
    state = category;
  }
}

@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value ?? const [];
  return notices.where((n) => !n.isRead).length;
}

@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value ?? const [];
  final filter = ref.watch(noticeFilterStateProvider);
  final category = ref.watch(categoryFilterStateProvider);

  final recentlyRead = ref.watch(recentlyReadProvider);
  final shown =
      notices
          .where(
            (n) =>
                (category == null || n.category == category) &&
                (filter == NoticeFilter.all ||
                    !n.isRead ||
                    recentlyRead.contains(n.id)),
          )
          .toList()
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  return shown;
}
