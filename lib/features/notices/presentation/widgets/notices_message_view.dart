import 'package:flutter/material.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';

class NoticesMessageView extends StatelessWidget {
  const NoticesMessageView({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.isError = false,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool isError;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;
    final accent = isError
        ? theme.colorScheme.error
        : theme.colorScheme.primary;
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.all(spacing.lg),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(alpha: 0.12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(spacing.lg),
                    child: Icon(
                      icon,
                      size: spacing.xl + spacing.sm,
                      color: accent,
                    ),
                  ),
                ),
                SizedBox(height: spacing.md),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: spacing.sm),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (action != null) ...[SizedBox(height: spacing.lg), action!],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
