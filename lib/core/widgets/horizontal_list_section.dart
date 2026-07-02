import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

class HorizontalListSection extends StatelessWidget {
  const HorizontalListSection({
    required this.height,
    required this.itemCount,
    required this.itemBuilder,
    this.spacing = AppSpacing.md,
    this.scrollable = true,
    super.key,
  });

  final double height;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double spacing;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
        physics: scrollable
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: spacing),
        itemBuilder: itemBuilder,
      ),
    );
  }
}
