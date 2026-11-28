import 'package:flutter/material.dart';

class AppColors {
  static const forest = Color(0xFF2B4A30);
  static const titleGreen = Color(0xFF2F5A3A);
  static const background = Color(0xFFA9BC85);
  static const progressCard = Color(0xFFDADADA);
  static const progressTrack = Color(0xFFB0B0B0);
  static const progressFill = Color(0xFF4F6F55);
  static const taskCard = Color(0xFFD9D8D0);
  static const checkbox = Color(0xFFB4BDB0);
  static const navBar = Color(0xFFDADADA);
  static const calendarSelected = Color(0xFFC3BA7B);
  static const tagMath = Color(0xFFC9D86B);
  static const tagMathText = Color(0xFF6B7A1F);
  static const tagPhysics = Color(0xFF5B8FD0);
  static const tagPhysicsText = Color(0xFF1F4E8C);
  static const tagHistory = Color(0xFFD86B6B);
  static const tagHistoryText = Color(0xFF8C1F1F);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.forest,
      primary: AppColors.forest,
    ),
    scaffoldBackgroundColor: AppColors.background,
    // fontFamily: 'Inter', // uncomment if you registered the font
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: AppColors.titleGreen,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppColors.titleGreen,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
      bodySmall: TextStyle(fontSize: 12, color: AppColors.titleGreen),
    ),
  );
}
