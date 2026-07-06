import 'package:flutter/material.dart';

/// Semantic color palette for Wildora
class AppColors {
  AppColors._();

  // Core Palette
  static const Color primary = Color(0xFF2E7D32);
  static const Color secondary = Color(0xFF81C784);
  static const Color accent = Color(0xFFF4D35E);
  static const Color background = Color(0xFFF8FAF7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFD32F2F);
  
  // Semantic Text Colors
  static const Color textPrimary = Color(0xFF1B1B1B);
  static const Color textSecondary = Color(0xFF4B4B4B);
  static const Color textDisabled = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Colors.white;

  // Semantic UI Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);
  
  // Opacity variants
  static Color primaryWithOpacity(double opacity) => primary.withOpacity(opacity);
}
