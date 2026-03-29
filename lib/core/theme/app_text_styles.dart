import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ─── Base Font Family ───
  static String get _fontFamily => GoogleFonts.inter().fontFamily!;
  static String get _displayFontFamily => GoogleFonts.poppins().fontFamily!;

  // ─── Temperature Display ───
  static TextStyle temperatureHero({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 96,
        fontWeight: FontWeight.w200,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.0,
        letterSpacing: -4,
      );

  static TextStyle temperatureLarge({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 64,
        fontWeight: FontWeight.w300,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.0,
        letterSpacing: -2,
      );

  static TextStyle temperatureMedium({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
      );

  static TextStyle temperatureSmall({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color:
            isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
      );

  // ─── Headers ───
  static TextStyle h1({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.2,
      );

  static TextStyle h2({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.3,
      );

  static TextStyle h3({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.3,
      );

  static TextStyle h4({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.4,
      );

  // ─── Body Text ───
  static TextStyle bodyLarge({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.5,
      );

  static TextStyle bodyMedium({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        height: 1.5,
      );

  static TextStyle bodySmall({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color:
            isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        height: 1.5,
      );

  // ─── Captions & Labels ───
  static TextStyle caption({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color:
            isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
        height: 1.4,
        letterSpacing: 0.4,
      );

  static TextStyle label({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color:
            isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        height: 1.4,
        letterSpacing: 0.1,
      );

  static TextStyle overline({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color:
            isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
        height: 1.4,
        letterSpacing: 1.5,
      );

  // ─── Button Text ───
  static TextStyle buttonLarge({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        letterSpacing: 0.5,
      );

  static TextStyle buttonMedium({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        letterSpacing: 0.4,
      );

  // ─── Weather-specific ───
  static TextStyle weatherCondition({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color:
            isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        height: 1.3,
      );

  static TextStyle locationTitle({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        letterSpacing: 0.5,
      );

  static TextStyle detailValue({bool isDark = true}) => TextStyle(
        fontFamily: _displayFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
      );

  static TextStyle detailLabel({bool isDark = true}) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color:
            isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
        letterSpacing: 0.5,
      );
}
