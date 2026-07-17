import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color background = Color(0xFFF7F3EA);
  static const Color backgroundSecondary = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFFFFBF3);
  static const Color surfaceLight = Color(0xFFF1E8D8);
  static const Color border = Color(0xFFE8DED0);
  static const Color white = Color(0xFF17130E);
  static const Color whiteSecondary = Color(0xFF50483E);
  static const Color textMuted = Color(0xFF8B8174);
  static const Color textDark = Color(0xFFAAA094);
  static const Color gold = Color(0xFFC9902E);
  static const Color goldLight = Color(0xFFF0C46B);
  static const Color goldDark = Color(0xFF8E5F18);
  static const Color success = Color(0xFF3E8B61);
  static const Color pending = Color(0xFFC68A2D);
  static const Color error = Color(0xFFB64B4B);
  static const Color black = Color(0xFF000000);
  static const Color cream = Color(0xFFFFFCF6);
  static const Color sage = Color(0xFF7A8E77);
  static const Color clay = Color(0xFFB77855);
  static const Color ink = Color(0xFF17130E);
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.backgroundSecondary,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceLight,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textFaint,
    required this.gold,
    required this.goldLight,
    required this.goldDark,
    required this.success,
    required this.pending,
    required this.error,
    required this.cream,
    required this.sage,
    required this.clay,
    required this.ink,
  });

  final Color background;
  final Color backgroundSecondary;
  final Color surface;
  final Color surfaceElevated;
  final Color surfaceLight;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textFaint;
  final Color gold;
  final Color goldLight;
  final Color goldDark;
  final Color success;
  final Color pending;
  final Color error;
  final Color cream;
  final Color sage;
  final Color clay;
  final Color ink;

  static const light = AppPalette(
    background: AppColors.background,
    backgroundSecondary: AppColors.backgroundSecondary,
    surface: AppColors.surface,
    surfaceElevated: AppColors.surfaceElevated,
    surfaceLight: AppColors.surfaceLight,
    border: AppColors.border,
    textPrimary: AppColors.white,
    textSecondary: AppColors.whiteSecondary,
    textMuted: AppColors.textMuted,
    textFaint: AppColors.textDark,
    gold: AppColors.gold,
    goldLight: AppColors.goldLight,
    goldDark: AppColors.goldDark,
    success: AppColors.success,
    pending: AppColors.pending,
    error: AppColors.error,
    cream: AppColors.cream,
    sage: AppColors.sage,
    clay: AppColors.clay,
    ink: AppColors.ink,
  );

  static const dark = AppPalette(
    background: Color(0xFF0F1012),
    backgroundSecondary: Color(0xFF0F1012),
    surface: Color(0xFF1A1B1E),
    surfaceElevated: Color(0xFF222327),
    surfaceLight: Color(0xFF2B2D31),
    border: Color(0xFF303236),
    textPrimary: Color(0xFFFFFCF6),
    textSecondary: Color(0xFFE8E1D5),
    textMuted: Color(0xFFAFA79A),
    textFaint: Color(0xFF77736C),
    gold: Color(0xFFE2AE49),
    goldLight: Color(0xFFF0C46B),
    goldDark: Color(0xFFC9902E),
    success: Color(0xFF75B88B),
    pending: Color(0xFFE2AE49),
    error: Color(0xFFE06B6B),
    cream: Color(0xFFFFFCF6),
    sage: Color(0xFF93A78D),
    clay: Color(0xFFC98663),
    ink: Color(0xFF0D0B08),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? backgroundSecondary,
    Color? surface,
    Color? surfaceElevated,
    Color? surfaceLight,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textFaint,
    Color? gold,
    Color? goldLight,
    Color? goldDark,
    Color? success,
    Color? pending,
    Color? error,
    Color? cream,
    Color? sage,
    Color? clay,
    Color? ink,
  }) {
    return AppPalette(
      background: background ?? this.background,
      backgroundSecondary: backgroundSecondary ?? this.backgroundSecondary,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceLight: surfaceLight ?? this.surfaceLight,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textFaint: textFaint ?? this.textFaint,
      gold: gold ?? this.gold,
      goldLight: goldLight ?? this.goldLight,
      goldDark: goldDark ?? this.goldDark,
      success: success ?? this.success,
      pending: pending ?? this.pending,
      error: error ?? this.error,
      cream: cream ?? this.cream,
      sage: sage ?? this.sage,
      clay: clay ?? this.clay,
      ink: ink ?? this.ink,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      backgroundSecondary:
          Color.lerp(backgroundSecondary, other.backgroundSecondary, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceLight: Color.lerp(surfaceLight, other.surfaceLight, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textFaint: Color.lerp(textFaint, other.textFaint, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldLight: Color.lerp(goldLight, other.goldLight, t)!,
      goldDark: Color.lerp(goldDark, other.goldDark, t)!,
      success: Color.lerp(success, other.success, t)!,
      pending: Color.lerp(pending, other.pending, t)!,
      error: Color.lerp(error, other.error, t)!,
      cream: Color.lerp(cream, other.cream, t)!,
      sage: Color.lerp(sage, other.sage, t)!,
      clay: Color.lerp(clay, other.clay, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
    );
  }
}

extension AppPaletteLookup on BuildContext {
  AppPalette get palette {
    return Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
  }
}
