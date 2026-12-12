import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/presentation/notice_category_ui.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';

class CategoryFilterBar extends ConsumerWidget {
  const CategoryFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(categoryFilterStateProvider);
    final spacing = context.spacing;

    void select(NoticeCategory? c) =>
        ref.read(categoryFilterStateProvider.notifier).select(c);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: spacing.md),
      child: Row(
        children: [
          _TopicChip(
            label: AppTextKeys.filterAllTopics.tr(),
            selected: selected == null,
            onTap: () => select(null),
          ),
          for (final c in NoticeCategory.values) ...[
            SizedBox(width: spacing.sm),
            _TopicChip(
              label: c.label,
              icon: c.icon,
              selected: selected == c,

              onTap: () => select(selected == c ? null : c),
            ),
          ],
        ],
      ),
    );
  }
}

class _TopicChip extends StatelessWidget {
  const _TopicChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final foreground = selected ? scheme.surface : scheme.onSurface;
    return ChoiceChip(
      showCheckmark: false,
      avatar: icon == null
          ? null
          : Icon(icon, size: spacing.md + spacing.xs, color: foreground),
      label: Text(label),
      labelStyle: TextStyle(
        color: foreground,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
      selected: selected,
      selectedColor: scheme.onSurface,
      backgroundColor: scheme.surfaceContainerHighest,
      side: BorderSide(
        color: selected ? scheme.onSurface : scheme.outlineVariant,
      ),
      shape: const StadiumBorder(),
      onSelected: (_) => onTap(),
    );
  }
}
