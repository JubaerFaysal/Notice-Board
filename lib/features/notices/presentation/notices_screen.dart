import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/features/notices/domain/notice_failure.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/category_filter_bar.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/debug_menu_button.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/language_switch.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/mark_all_read_button.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/notice_card.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/notice_skeleton.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/status_segmented_control.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/notices_message_view.dart';
import 'package:ten_minute_school/features/notices/presentation/widgets/notices_summary_row.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    context.locale;

    ref.listen(saveFailureProvider, (_, event) {
      if (event == null) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(
                  Icons.sync_problem_rounded,
                  color: Theme.of(context).colorScheme.error,
                ),
                SizedBox(width: context.spacing.sm + context.spacing.xs),
                Expanded(
                  child: Text(
                    (event.forAll
                            ? AppTextKeys.saveFailedAll
                            : AppTextKeys.saveFailed)
                        .tr(),
                  ),
                ),
              ],
            ),
            action: SnackBarAction(
              label: AppTextKeys.retry.tr(),
              onPressed: event.retry,
            ),
          ),
        );
    });

    final spacing = context.spacing;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: spacing.xl * 2 + spacing.sm,
        titleSpacing: spacing.md + spacing.xs,
        title: const _ScreenTitle(),
        actions: [
          const LanguageSwitch(),
          SizedBox(width: spacing.xs),
          const MarkAllReadButton(),
          if (kDebugMode) const DebugMenuButton(),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: Column(
        children: [
          Material(
            color: scheme.surfaceContainerHighest,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.md,
                    vertical: spacing.sm,
                  ),
                  child: const StatusSegmentedControl(),
                ),
                const CategoryFilterBar(),
                SizedBox(height: spacing.md),
                Divider(height: 1, color: scheme.outlineVariant),
              ],
            ),
          ),
          const NoticesSummaryRow(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _refresh(ref),
              child: const _NoticesBody(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScreenTitle extends ConsumerWidget {
  const _ScreenTitle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final loaded = ref.watch(noticesControllerProvider).hasValue;
    final unread = NumberFormat.decimalPattern(
      context.locale.toString(),
    ).format(ref.watch(unreadCountProvider));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppTextKeys.screenTitle.tr(),
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (loaded)
          Text(
            AppTextKeys.unreadCount.tr(args: [unread]),
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

Future<void> _refresh(WidgetRef ref) async {
  ref.read(recentlyReadProvider.notifier).clear();
  ref.invalidate(noticesControllerProvider);
}

class _NoticesBody extends ConsumerWidget {
  const _NoticesBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final filter = ref.watch(noticeFilterStateProvider);
    final visible = ref.watch(visibleNoticesProvider);
    final spacing = context.spacing;

    final notices = state.value;
    if (state.isLoading) return const NoticeSkeletonList();

    if (state.hasError && !state.isLoading) {
      final error = state.error;
      final offline =
          error is NoticeFailure && error.type == NoticeFailureType.offline;
      return NoticesMessageView(
        isError: true,
        icon: offline ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
        title: offline
            ? AppTextKeys.errorOfflineTitle.tr()
            : AppTextKeys.errorServerTitle.tr(),
        body: offline
            ? AppTextKeys.errorOfflineBody.tr()
            : AppTextKeys.errorServerBody.tr(),
        action: FilledButton.icon(
          onPressed: () {
            ref.read(recentlyReadProvider.notifier).clear();
            ref.invalidate(noticesControllerProvider);
          },
          icon: const Icon(Icons.refresh_rounded),
          label: Text(AppTextKeys.retry.tr()),
        ),
      );
    }

    if (notices == null) return const NoticeSkeletonList();
    if (notices.isEmpty) {
      return NoticesMessageView(
        icon: Icons.inbox_outlined,
        title: AppTextKeys.emptyTitle.tr(),
        body: AppTextKeys.emptyBody.tr(),
      );
    }
    if (visible.isEmpty) {
      return filter == NoticeFilter.unread
          ? NoticesMessageView(
              icon: Icons.check_circle_outline_rounded,
              title: AppTextKeys.caughtUpTitle.tr(),
              body: AppTextKeys.caughtUpBody.tr(),
            )
          : NoticesMessageView(
              icon: Icons.inbox_outlined,
              title: AppTextKeys.emptyTitle.tr(),
              body: AppTextKeys.emptyBody.tr(),
            );
    }
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(spacing.md),
      itemCount: visible.length,
      separatorBuilder: (_, _) => SizedBox(height: spacing.sm + spacing.xs),
      itemBuilder: (_, i) => NoticeCard(notice: visible[i]),
    );
  }
}
