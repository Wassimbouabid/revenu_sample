import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class PremiumBadge extends StatelessWidget {
  const PremiumBadge({this.onDark = false, super.key});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color = onDark ? Colors.white : AppColors.ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.lock, size: 11, color: color),
        const SizedBox(width: 3),
        Text(
          'PREMIUM',
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}
