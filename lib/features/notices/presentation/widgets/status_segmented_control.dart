import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';

class StatusSegmentedControl extends ConsumerWidget {
  const StatusSegmentedControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(noticeFilterStateProvider);
    final unread = ref.watch(unreadCountProvider);
    final spacing = context.spacing;
    final scheme = Theme.of(context).colorScheme;

    void select(NoticeFilter f) =>
        ref.read(noticeFilterStateProvider.notifier).select(f);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(spacing.sm),
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing.xs),
        child: Row(
          children: [
            Expanded(
              child: _Segment(
                label: AppTextKeys.filterAll.tr(),
                selected: selected == NoticeFilter.all,
                onTap: () => select(NoticeFilter.all),
              ),
            ),
            Expanded(
              child: _Segment(
                label: AppTextKeys.filterUnread.tr(),
                count: unread,
                selected: selected == NoticeFilter.unread,
                onTap: () => select(NoticeFilter.unread),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count = 0,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;
    final locale = context.locale.toString();

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? scheme.surfaceContainerHighest : null,
            borderRadius: BorderRadius.circular(spacing.sm),
            border: selected ? Border.all(color: scheme.outlineVariant) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: selected ? scheme.onSurface : scheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              if (count > 0) ...[
                SizedBox(width: spacing.sm),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(spacing.md),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.sm,
                      vertical: spacing.xs / 2,
                    ),
                    child: Text(
                      NumberFormat.decimalPattern(locale).format(count),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
