import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color duoGreen = Color(0xFF58CC02);
  static const Color duoDark = Color(0xFF0F1624);
  static const Color duoPurple = Color(0xFF7F4FFF);
  static const Color duoPink = Color(0xFFFF4F8B);
  static const Color duoBlue = Color(0xFF2EC2FF);
  static const Color duoOrange = Color(0xFFFF8C32);
  static const Color surfaceDark = Color(0xFF161D2E);
  static const Color surfaceDim = Color(0xFF0B1020);
  static const Color border = Color(0xFF243048);

  // Legacy palette (kept for backward compatibility with existing screens)
  static const Color orange = Color(0xFFFB8C00);
  static const Color yellow = Color(0xFFFFC107);
  static const Color purple = Color(0xFF7E57C2);
  static const Color green = Color(0xFF43A047);
  static const Color pink = Color(0xFFFF2D7A);
  static const Color blue = Color(0xFF2196F3);
  static const Color dark = Color(0xFF1F2430);
  static const Color tileGrey = Color(0xFFF1F3F6);
}

class AppTheme {
  AppTheme._();

  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.duoGreen,
        brightness: Brightness.dark,
        primary: AppColors.duoGreen,
        onPrimary: Colors.black,
        surface: AppColors.surfaceDark,
        onSurface: Colors.white,
        secondary: AppColors.duoBlue,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      canvasColor: Colors.transparent,
      cardTheme: base.cardTheme.copyWith(
        color: Colors.white.withOpacity(0.05),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.border, width: 1.4),
        ),
      ),
      bottomNavigationBarTheme: base.bottomNavigationBarTheme.copyWith(
        backgroundColor: AppColors.surfaceDim.withOpacity(0.95),
        selectedItemColor: AppColors.duoGreen,
        unselectedItemColor: Colors.white.withOpacity(0.6),
        showUnselectedLabels: true,
        elevation: 24,
        type: BottomNavigationBarType.fixed,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.duoGreen,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.duoPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.white30, width: 1.2),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      textTheme: base.textTheme.copyWith(
        displayLarge: base.textTheme.displayLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        displayMedium: base.textTheme.displayMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.5),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: Colors.white.withOpacity(0.05),
        selectedColor: AppColors.duoPurple.withOpacity(0.3),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        labelStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          color: Colors.white,
        ),
        contentTextStyle: base.textTheme.bodyLarge?.copyWith(
          color: Colors.white70,
        ),
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        filled: true,
        fillColor: Colors.white.withOpacity(0.04),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.duoGreen, width: 2),
        ),
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
      ),
      dividerTheme: base.dividerTheme.copyWith(
        color: Colors.white12,
        thickness: 1,
      ),
    );
  }
}
