import 'package:flutter/material.dart';

class OnboardingSelectData {
  final String title;
  final String description;
  final String imagePath;
  final Icon icon;
  final Color color;
  
  
  const OnboardingSelectData({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.icon,
    required this.color,
  });
}
