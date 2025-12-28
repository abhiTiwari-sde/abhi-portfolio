import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTextStyles {
  static TextStyle get heroTitle => AppTypography.textTheme.displayLarge!;
  static TextStyle get heroSubtitle => AppTypography.textTheme.titleMedium!.copyWith(
        color: AppColors.accent,
        letterSpacing: 2,
      );
  static TextStyle get body => AppTypography.textTheme.bodyLarge!;
  static TextStyle get sectionTitle => AppTypography.textTheme.headlineSmall!;
  static TextStyle get chip => AppTypography.textTheme.bodyMedium!.copyWith(
        color: AppColors.textPrimary,
      );
  static TextStyle get button => AppTypography.textTheme.labelLarge!;

  static TextStyle get titleMedium => AppTypography.textTheme.titleMedium!;
}
