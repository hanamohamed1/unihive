// utils/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Original App Colors
  static const Color primaryBlue = Color(0xFF223A5E); // Dark blue from library
  static const Color secondaryBlue = Color(
    0xFF4F8FF9,
  ); // Light blue from library
  static const Color accentBlue = Color(
    0xFF6C87AE,
  ); // Blue-gray from notifications
  static const Color chatBlue = Color.fromARGB(
    255,
    16,
    108,
    162,
  ); // Cyan from chat
  static const Color darkBackground = Color(
    0xFF23272F,
  ); // Dark background from chat
  static const Color darkCard = Color(0xFF2E2E2E); // Example dark card color

  // Light Theme Colors
  static const Color backgroundColor = Colors.white;
  static const Color cardColor = Color(0xFFF1F3F4);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color lightBlue = Color(0xFFE2ECF7);

  // Dark Theme Colors
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFFB0B3B8);
  static const Color darkPrimaryBlue = Color(
    0xFF63B3ED,
  ); // Lighter blue for dark mode
  static const Color card = Color(0xFFE2ECF7); // Light card color

  // Gradients
  static final headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      const Color.fromARGB(255, 84, 122, 178),
      const Color.fromARGB(255, 214, 228, 251),
    ],
  );

  static final darkHeaderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkBackground, darkCard],
  );

  // Theme Data
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: backgroundColor,
    cardColor: cardColor,
    primaryColor: primaryBlue,
    colorScheme: ColorScheme.light(
      primary: primaryBlue,
      secondary: secondaryBlue,
      surface: cardColor,
      background: backgroundColor,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: textPrimary),
      headlineMedium: TextStyle(color: textPrimary),
      titleLarge: TextStyle(color: textPrimary),
      bodyLarge: TextStyle(color: textPrimary),
      bodyMedium: TextStyle(color: textSecondary),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    cardColor: darkCard,
    primaryColor: darkPrimaryBlue,
    colorScheme: ColorScheme.dark(
      primary: darkPrimaryBlue,
      secondary: secondaryBlue,
      surface: darkCard,
      background: darkBackground,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: darkTextPrimary),
      headlineMedium: TextStyle(color: darkTextPrimary),
      titleLarge: TextStyle(color: darkTextPrimary),
      bodyLarge: TextStyle(color: darkTextPrimary),
      bodyMedium: TextStyle(color: darkTextSecondary),
    ),
  );
}
