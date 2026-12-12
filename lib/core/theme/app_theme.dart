import 'package:flutter/material.dart';
import 'package:ten_minute_school/core/theme/app_palette.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';

abstract final class AppTheme {
  static final light = _build(_lightScheme);
  static final dark = _build(_darkScheme);

  static Color _blend(Color a, Color b, double t) => Color.lerp(a, b, t)!;

  static final _lightScheme =
      ColorScheme.fromSeed(
        seedColor: AppPalette.brand,
        error: AppPalette.danger,
      ).copyWith(
        primary: AppPalette.brand,
        onPrimary: Colors.white,
        primaryContainer: _blend(AppPalette.tint, AppPalette.brand, 0.18),
        onPrimaryContainer: AppPalette.ink,
        secondaryContainer: _blend(AppPalette.tint, AppPalette.brand, 0.22),
        onSecondaryContainer: AppPalette.ink,
        surface: AppPalette.tint,
        onSurface: AppPalette.ink,
        onSurfaceVariant: _blend(AppPalette.ink, AppPalette.tint, 0.38),
        surfaceContainerLowest: Colors.white,
        surfaceContainerLow: _blend(AppPalette.tint, Colors.white, 0.6),
        surfaceContainer: _blend(AppPalette.tint, Colors.white, 0.4),
        surfaceContainerHigh: _blend(AppPalette.tint, AppPalette.brand, 0.1),
        surfaceContainerHighest: Colors.white,
        outlineVariant: _blend(AppPalette.tint, AppPalette.ink, 0.15),
        error: AppPalette.danger,
        onError: Colors.white,
      );

  static final _darkScheme =
      ColorScheme.fromSeed(
        seedColor: AppPalette.brand,
        brightness: Brightness.dark,
        error: AppPalette.danger,
      ).copyWith(
        primary: _blend(AppPalette.brand, AppPalette.tint, 0.25),
        onPrimary: AppPalette.ink,
        primaryContainer: _blend(AppPalette.ink, AppPalette.brand, 0.35),
        onPrimaryContainer: AppPalette.tint,
        secondaryContainer: _blend(AppPalette.ink, AppPalette.brand, 0.45),
        onSecondaryContainer: AppPalette.tint,
        surface: AppPalette.ink,
        onSurface: AppPalette.tint,
        onSurfaceVariant: _blend(AppPalette.tint, AppPalette.ink, 0.35),
        surfaceContainerLowest: _blend(AppPalette.ink, Colors.black, 0.25),
        surfaceContainerLow: _blend(AppPalette.ink, AppPalette.tint, 0.04),
        surfaceContainer: _blend(AppPalette.ink, AppPalette.tint, 0.07),
        surfaceContainerHigh: _blend(AppPalette.ink, AppPalette.tint, 0.11),
        surfaceContainerHighest: _blend(AppPalette.ink, AppPalette.tint, 0.16),
        outlineVariant: _blend(AppPalette.ink, AppPalette.tint, 0.2),
        error: AppPalette.danger,
        onError: Colors.white,
      );

  static ThemeData _build(ColorScheme scheme) {
    const spacing = AppSpacing();
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [spacing],

      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surfaceContainerHighest,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radius),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.onSurface,
        contentTextStyle: TextStyle(color: scheme.surface),
        actionTextColor: scheme.brightness == Brightness.light
            ? _blend(AppPalette.brand, AppPalette.tint, 0.45)
            : AppPalette.brand,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radius),
        ),
      ),
    );
  }
}
