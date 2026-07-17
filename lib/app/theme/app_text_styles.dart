import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const String _displayFamily = 'Oswald';
  static const String _bodyFamily = 'Inter';

  static TextStyle get displayLarge => const TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: ['Arial Narrow', 'Helvetica Neue', 'Arial'],
        color: AppColors.white,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.05,
      );

  static TextStyle get headingLarge => const TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: ['Arial Narrow', 'Helvetica Neue', 'Arial'],
        color: AppColors.white,
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.1,
      );

  static TextStyle get headingMedium => const TextStyle(
        fontFamily: _bodyFamily,
        fontFamilyFallback: ['Helvetica Neue', 'Arial'],
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get bodyLarge => const TextStyle(
        fontFamily: _bodyFamily,
        fontFamilyFallback: ['Helvetica Neue', 'Arial'],
        color: AppColors.whiteSecondary,
        fontSize: 16,
      );

  static TextStyle get bodyMedium => const TextStyle(
        fontFamily: _bodyFamily,
        fontFamilyFallback: ['Helvetica Neue', 'Arial'],
        color: AppColors.textMuted,
        fontSize: 14,
      );

  static TextStyle get label => const TextStyle(
        fontFamily: _bodyFamily,
        fontFamilyFallback: ['Helvetica Neue', 'Arial'],
        color: AppColors.textMuted,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      );

  static TextStyle get metric => const TextStyle(
        fontFamily: _bodyFamily,
        fontFamilyFallback: ['Helvetica Neue', 'Arial'],
        color: AppColors.gold,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      );
}
