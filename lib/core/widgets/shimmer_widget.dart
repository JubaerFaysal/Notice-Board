import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ten_minute_school/core/theme/app_spacing.dart';

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({super.key, this.width, this.height, this.borderRadius});

  final double? width;
  final double? height;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Shimmer.fromColors(
      baseColor: scheme.surfaceContainerHigh,
      highlightColor: scheme.surface,
      child: Container(
        height: height ?? spacing.md + spacing.xs,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(borderRadius ?? spacing.radius),
        ),
      ),
    );
  }
}
