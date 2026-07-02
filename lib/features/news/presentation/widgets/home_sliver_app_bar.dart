import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({required this.dateLabel, super.key});

  final String dateLabel;

  static const double _toolbarHeight = 68;

  static const double pinnedHeight = _toolbarHeight + 1;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: AppColors.background,
      surfaceTintColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      shadowColor: Colors.black26,
      titleSpacing: AppSpacing.page,
      toolbarHeight: _toolbarHeight,
      centerTitle: false,
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Image(
            image: AssetImage('assets/images/revenu_logo.png'),
            height: 30,
            filterQuality: FilterQuality.medium,
          ),
          const SizedBox(height: 4),
          Text(
            dateLabel.toUpperCase(),
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
              color: AppColors.inkFaint,
            ),
          ),
        ],
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1),
      ),
    );
  }
}
