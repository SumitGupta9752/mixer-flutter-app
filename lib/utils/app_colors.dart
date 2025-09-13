import 'package:flutter/material.dart';

class AppColors {
  // Primary colors from the design
  static const Color primary = Color(0xFF8B2795); // Purple primary
  static const Color primaryLight = Color(0xFFB85FC3);
  static const Color primaryDark = Color(0xFF6B1F70);
  
  // Secondary colors
  static const Color secondary = Color(0xFFE8A87C); // Orange/gold accent
  static const Color secondaryLight = Color(0xFFF2C19B);
  
  // Background colors
  static const Color background = Color(0xFFF8F8F8);
  static const Color cardBackground = Colors.white;
  static const Color surfaceColor = Color(0xFFF5F5F5);
  
  // Text colors
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
  static const Color textWhite = Colors.white;
  
  // Button colors
  static const Color buttonPrimary = Color(0xFF8B2795);
  static const Color buttonSecondary = Color(0xFFE8A87C);
  static const Color buttonDisabled = Color(0xFFE0E0E0);
  
  // Border colors
  static const Color borderLight = Color(0xFFE8E8E8);
  static const Color borderMedium = Color(0xFFCCCCCC);
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF8B2795), Color(0xFFB85FC3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFFE8A87C), Color(0xFFF2C19B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
