import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._internal();

  static final AppTypography _instance = AppTypography._internal();

  static AppTypography get instance => _instance;

  final colors = AppColors.instance;



  TextStyle get h1 => TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: colors.blue900,
  );

  TextStyle get h2 => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: colors.blue800,
  );

  TextStyle get h3 => TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: colors.blue700,
  );

  TextStyle get bodyLarge => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: colors.blue900,
  );

  TextStyle get bodyMedium => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: colors.blue800,
  );

  TextStyle get caption => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: colors.blue600,
  );

  TextStyle get button => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: colors.blue50,
  );
}
