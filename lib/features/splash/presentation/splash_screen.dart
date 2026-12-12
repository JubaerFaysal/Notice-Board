import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/core/router/app_router.dart';
import 'package:ten_minute_school/core/theme/app_palette.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';

const _splashDuration = Duration(milliseconds: 1800);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_splashDuration, () {
      if (mounted) context.go(AppRoutes.notices);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;
    final tileSize = spacing.xl * 3;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppPalette.brand,
        body: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutBack,
            builder: (context, t, child) => Opacity(
              opacity: t.clamp(0, 1),
              child: Transform.scale(scale: 0.8 + 0.2 * t, child: child),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: tileSize,
                  height: tileSize,
                  decoration: BoxDecoration(
                    color: AppPalette.tint,
                    borderRadius: BorderRadius.circular(spacing.radius * 1.5),
                  ),
                  child: Icon(
                    Icons.notifications_active_rounded,
                    size: spacing.xl + spacing.md,
                    color: AppPalette.brand,
                  ),
                ),
                SizedBox(height: spacing.lg),
                Text(
                  AppTextKeys.appTitle.tr(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: AppPalette.tint,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: spacing.sm),
                Text(
                  AppTextKeys.splashTagline.tr(),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppPalette.tint.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
