import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/debug/debug_flags.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';

class DebugMenuButton extends StatelessWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.more_vert_rounded),
      tooltip: AppTextKeys.debugMenuTooltip.tr(),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        builder: (_) => const _DebugSheet(),
      ),
    );
  }
}

class _DebugSheet extends ConsumerWidget {
  const _DebugSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(debugFlagsProvider);
    final notifier = ref.read(debugFlagsProvider.notifier);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(
              AppTextKeys.debugMenuTitle.tr(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          SwitchListTile(
            title: Text(AppTextKeys.debugFailNextLoad.tr()),
            value: flags.failNextLoad,
            onChanged: notifier.setFailNextLoad,
          ),
          SwitchListTile(
            title: Text(AppTextKeys.debugFailNextSave.tr()),
            value: flags.failNextSave,
            onChanged: notifier.setFailNextSave,
          ),
          SwitchListTile(
            title: Text(AppTextKeys.debugForceEmpty.tr()),
            value: flags.forceEmpty,
            onChanged: notifier.setForceEmpty,
          ),
        ],
      ),
    );
  }
}
