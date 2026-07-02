import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/horizontal_list_section.dart';
import 'shimmer.dart';
import 'skeleton_box.dart';

part 'home_skeleton/article_row_skeleton.dart';

class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  static const List<double> _chipWidths = [64, 88, 76, 96, 70];

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.md,
          bottom: AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HorizontalListSection(
              height: 78,
              itemCount: 4,
              scrollable: false,
              itemBuilder: (_, _) => const SkeletonBox(
                width: 156,
                height: 78,
                radius: AppSpacing.radiusSm,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            HorizontalListSection(
              height: 34,
              itemCount: _chipWidths.length,
              spacing: AppSpacing.sm,
              scrollable: false,
              itemBuilder: (_, i) => SkeletonBox(
                width: _chipWidths[i],
                height: 34,
                radius: 999,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _header(),
            const SizedBox(height: AppSpacing.md),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
              child: SkeletonBox(
                width: double.infinity,
                height: 190,
                radius: AppSpacing.radius,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _header(),
            const SizedBox(height: AppSpacing.lg),
            for (var i = 0; i < 4; i++) ...[
              const _ArticleRowSkeleton(),
              const SizedBox(height: AppSpacing.lg),
            ],
          ],
        ),
      ),
    );
  }

  static Widget _header() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
      child: SkeletonBox(width: 150, height: 18, radius: 6),
    );
  }
}
