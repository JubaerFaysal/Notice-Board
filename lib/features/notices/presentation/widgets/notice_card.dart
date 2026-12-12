import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';
import 'package:ten_minute_school/features/notices/presentation/notice_category_ui.dart';
import 'package:ten_minute_school/features/notices/presentation/notices_controller.dart';
import 'package:ten_minute_school/features/notices/presentation/providers/notice_ui_state.dart';

class NoticeCard extends ConsumerWidget {
  const NoticeCard({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;
    final expanded = ref.watch(
      expandedNoticesProvider.select((ids) => ids.contains(notice.id)),
    );
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;

    final title = notice.titleFor(lang);
    final time = DateFormat.jm(
      context.locale.toString(),
    ).format(notice.publishedAt);
    final category = notice.category.label;
    final metaColor = unread ? scheme.primary : scheme.onSurfaceVariant;

    void onTap() {
      ref.read(expandedNoticesProvider.notifier).toggle(notice.id);
      if (unread) {
        ref.read(noticesControllerProvider.notifier).markRead(notice.id);
      }
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      color: unread
          ? scheme.surfaceContainerHighest
          : scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.radius),
        side: BorderSide(
          color: unread
              ? scheme.primary.withValues(alpha: 0.4)
              : scheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            if (unread)
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: spacing.xs,
                child: ColoredBox(color: scheme.primary),
              ),
            Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _IconTile(icon: notice.category.icon, highlighted: unread),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          container: true,
                          excludeSemantics: true,
                          button: true,
                          expanded: expanded,
                          onTap: onTap,
                          onTapHint: AppTextKeys.semanticsTapToOpen.tr(),
                          label:
                              '${unread ? AppTextKeys.semanticsUnread.tr() : AppTextKeys.semanticsRead.tr()}, $title, $category · $time',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (unread) ...[
                                    _Dot(color: metaColor),
                                    SizedBox(width: spacing.sm - 2),
                                    const _NewLabel(),
                                    SizedBox(width: spacing.sm),
                                  ],
                                  Flexible(
                                    child: Text(
                                      time,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(
                                            color: metaColor,
                                            fontWeight: unread
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                          ),
                                    ),
                                  ),
                                  if (notice.hasLink) ...[
                                    SizedBox(width: spacing.sm),
                                    Icon(
                                      Icons.attach_file_rounded,
                                      size: spacing.md,
                                      color: metaColor,
                                    ),
                                  ],
                                ],
                              ),
                              SizedBox(height: spacing.xs),
                              Text(
                                title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: unread
                                      ? scheme.onSurface
                                      : scheme.onSurfaceVariant,
                                  fontWeight: unread
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: spacing.xs),
                              AnimatedSize(
                                duration: const Duration(milliseconds: 200),
                                alignment: Alignment.topCenter,
                                child: Text(
                                  notice.bodyFor(lang),
                                  maxLines: expanded ? null : 2,
                                  overflow: expanded
                                      ? TextOverflow.visible
                                      : TextOverflow.ellipsis,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: unread
                                        ? scheme.onSurface
                                        : scheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        if (notice.hasLink)
                          _AttachmentButton(link: notice.link!),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              top: 0,
              end: 0,
              child: _CategoryTab(notice: notice, highlighted: unread),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({required this.notice, required this.highlighted});

  final Notice notice;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final foreground = highlighted ? scheme.onPrimary : scheme.onSurfaceVariant;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: highlighted ? scheme.primary : scheme.surfaceContainerHigh,
        borderRadius: BorderRadiusDirectional.only(
          bottomStart: Radius.circular(spacing.radius),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.xs + 2,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(notice.category.icon, size: spacing.md, color: foreground),
            SizedBox(width: spacing.xs + 2),
            Text(
              notice.category.label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachmentButton extends StatelessWidget {
  const _AttachmentButton({required this.link});

  final String link;

  Future<void> _show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppTextKeys.attachmentTitle.tr()),
        content: SelectableText(link),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(AppTextKeys.close.tr()),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.copy_rounded),
            label: Text(AppTextKeys.copyLink.tr()),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              await Clipboard.setData(ClipboardData(text: link));
              if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              messenger
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(AppTextKeys.linkCopied.tr()),
                    duration: const Duration(seconds: 2),
                  ),
                );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.only(top: spacing.sm + spacing.xs),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          icon: Icon(Icons.link_rounded, size: spacing.md + spacing.xs),
          label: Text(AppTextKeys.viewAttachment.tr()),
          style: OutlinedButton.styleFrom(
            foregroundColor: scheme.primary,
            side: BorderSide(color: scheme.primary.withValues(alpha: 0.4)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(spacing.sm + 2),
            ),
          ),
          onPressed: () => _show(context),
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.highlighted});

  final IconData icon;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Container(
      width: spacing.xl + spacing.md,
      height: spacing.xl + spacing.md,
      decoration: BoxDecoration(
        color: highlighted
            ? scheme.primaryContainer
            : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(spacing.md - 2),
      ),
      child: Icon(
        icon,
        color: highlighted ? scheme.primary : scheme.onSurfaceVariant,
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final size = context.spacing.sm;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(spacing.md),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.sm + 2,
          vertical: spacing.xs / 2,
        ),
        child: Text(
          AppTextKeys.statusNew.tr(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: scheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
