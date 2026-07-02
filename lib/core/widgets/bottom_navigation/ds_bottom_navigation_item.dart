import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class DSBottomNavigationItem {
  const DSBottomNavigationItem({
    required this.icon,
    required this.label,
    this.activeIcon,
  });

  final IconData icon;
  final IconData? activeIcon;
  final String label;
}

class DSBottomNavigationStyle {
  const DSBottomNavigationStyle({
    this.backgroundColor = AppColors.background,
    this.tintColor = AppColors.primary,
    this.inactiveIconColor = AppColors.inkFaint,
    this.inactiveLabelColor = AppColors.inkFaint,
    this.activeLabelColor,
    this.bubbleColor,
    this.barHeight = 68,
    this.bubbleSize = 52,
    this.elevation = 10,
    this.cornerRadius = 36,
    this.horizontalMargin = 16,
    this.iconSize = 24,
    this.labelStyle,
    this.animationDuration = const Duration(milliseconds: 350),
    this.animationCurve = Curves.easeOutCubic,
  });

  final Color backgroundColor;
  final Color tintColor;
  final Color inactiveIconColor;
  final Color inactiveLabelColor;

  final Color? activeLabelColor;

  final Color? bubbleColor;

  final double barHeight;
  final double bubbleSize;
  final double elevation;
  final double cornerRadius;
  final double horizontalMargin;
  final double iconSize;

  final TextStyle? labelStyle;

  final Duration animationDuration;
  final Curve animationCurve;

  Color resolvedActiveLabelColor() => activeLabelColor ?? tintColor;
  Color resolvedBubbleColor() => bubbleColor ?? backgroundColor;
}
