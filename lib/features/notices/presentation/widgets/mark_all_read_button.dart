import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_filter.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';

class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider);
    final saving = ref.watch(markAllInFlightProvider);
    final scheme = Theme.of(context).colorScheme;
    return IconButton(
      icon: const Icon(Icons.done_all_rounded),
      style: IconButton.styleFrom(
        foregroundColor: scheme.primary,
        disabledForegroundColor: scheme.onSurfaceVariant.withValues(alpha: 0.5),
      ),
      tooltip: AppTextKeys.markAllRead.tr(),
      onPressed: unread == 0 || saving
          ? null
          : () => ref.read(noticesControllerProvider.notifier).markAllRead(),
    );
  }
}
