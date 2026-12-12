import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final isBangla = context.locale.languageCode == 'bn';
    final height = spacing.lg + spacing.sm;
    final width = spacing.xl * 3;

    Widget label(String text, {required bool active}) => Expanded(
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,

            color: active ? scheme.surface : scheme.onSurface,
          ),
        ),
      ),
    );

    return Semantics(
      label: AppTextKeys.languageSwitchTooltip.tr(),
      toggled: isBangla,
      onTap: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
      child: ExcludeSemantics(
        child: GestureDetector(
          onTap: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
          child: Container(
            width: width,
            height: height,
            padding: EdgeInsets.all(spacing.xs / 2),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(height),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Stack(
              children: [
                AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  alignment: isBangla
                      ? AlignmentDirectional.centerEnd
                      : AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: 0.5,
                    heightFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: scheme.onSurface,
                        borderRadius: BorderRadius.circular(height),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    label(AppTextKeys.languageLabelEn.tr(), active: !isBangla),
                    label(AppTextKeys.languageLabelBn.tr(), active: isBangla),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
