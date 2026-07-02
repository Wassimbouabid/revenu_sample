import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static const String _serif = 'Georgia';

  static const TextTheme textTheme = TextTheme(
    displaySmall: TextStyle(
      fontFamily: _serif,
      fontSize: 28,
      height: 1.15,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      color: AppColors.ink,
    ),
    headlineMedium: TextStyle(
      fontFamily: _serif,
      fontSize: 22,
      height: 1.2,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
      color: AppColors.ink,
    ),
    titleLarge: TextStyle(
      fontFamily: _serif,
      fontSize: 18,
      height: 1.25,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
    titleMedium: TextStyle(
      fontSize: 15,
      height: 1.3,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.45,
      color: AppColors.inkSoft,
    ),
    bodySmall: TextStyle(
      fontSize: 12.5,
      height: 1.4,
      color: AppColors.inkSoft,
    ),
    labelLarge: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
      color: AppColors.inkSoft,
    ),
  );
}
