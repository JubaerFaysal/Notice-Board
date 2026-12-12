import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/core/widgets/shimmer_widget.dart';

class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Semantics(
      label: AppTextKeys.semanticsLoading.tr(),
      child: ExcludeSemantics(
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(spacing.md),
          itemCount: 6,
          separatorBuilder: (_, _) => SizedBox(height: spacing.sm + spacing.xs),
          itemBuilder: (_, _) => const _SkeletonCard(),
        ),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  Widget _line(double widthFactor, double height) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: FractionallySizedBox(
      widthFactor: widthFactor,
      child: ShimmerWidget(height: height, borderRadius: 6),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(spacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerWidget(
              width: spacing.xl + spacing.md,
              height: spacing.xl + spacing.md,
              borderRadius: spacing.md - 2,
            ),
            SizedBox(width: spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line(0.4, spacing.md - 2),
                  SizedBox(height: spacing.sm + spacing.xs),
                  _line(0.7, spacing.lg - 2),
                  SizedBox(height: spacing.sm + spacing.xs),
                  _line(1, spacing.md - 2),
                  SizedBox(height: spacing.sm),
                  _line(0.8, spacing.md - 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
