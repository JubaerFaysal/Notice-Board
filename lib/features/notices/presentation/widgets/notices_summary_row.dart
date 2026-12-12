import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';

class NoticesSummaryRow extends ConsumerWidget {
  const NoticesSummaryRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    if (!state.hasValue || state.isLoading || state.hasError) {
      return const SizedBox.shrink();
    }
    final shown = ref.watch(visibleNoticesProvider).length;
    final filter = ref.watch(noticeFilterStateProvider);
    final spacing = context.spacing;
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    final count = NumberFormat.decimalPattern(
      context.locale.toString(),
    ).format(shown);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.md + spacing.xs,
        spacing.md,
        spacing.md + spacing.xs,
        0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(AppTextKeys.sectionToday.tr(), style: style),
          Text(
            (filter == NoticeFilter.unread
                    ? AppTextKeys.unreadCount
                    : AppTextKeys.noticesCount)
                .tr(args: [count]),
            style: style,
          ),
        ],
      ),
    );
  }
}
