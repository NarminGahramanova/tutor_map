import 'package:flutter/material.dart';

class AppColors {
  AppColors._internal();

  static final AppColors _instance = AppColors._internal();

  static AppColors get instance => _instance;



  final Color blue50  = const Color(0xFFF4F5FF);
  final Color blue100 = const Color(0xFFDEE1FF);
  final Color blue200 = const Color(0xFFCED2FF);
  final Color blue300 = const Color(0xFFB7BEFF);
  final Color blue400 = const Color(0xFFA9B1FF);
  final Color blue500 = const Color(0xFF949EFF);
  final Color blue600 = const Color(0xFF8790E8);
  final Color blue700 = const Color(0xFF6970B5);
  final Color blue800 = const Color(0xFF51578C);
  final Color blue900 = const Color(0xFF3E426B);
}

