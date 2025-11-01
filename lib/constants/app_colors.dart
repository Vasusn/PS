import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF81C784);
  
  // Accent Colors
  static const Color accent = Color(0xFF66BB6A);
  
  // Text Colors
  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.black54;
  static const Color textLight = Colors.white;
  static const Color textHint = Colors.grey;
  
  // Background Colors
  static const Color background = Colors.white;
  static Color backgroundLight = Colors.grey.shade50;
  static Color backgroundGrey = Colors.grey.shade100;
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  static const Color info = Color(0xFF2196F3);
  
  // Card Colors
  static const Color cardGreen = Color(0xFF4CAF50);
  static const Color cardBlue = Color(0xFF2196F3);
  static const Color cardCyan = Color(0xFF00BCD4);
  static const Color cardOrange = Color(0xFFFF9800);
  static const Color cardPurple = Color(0xFF9C27B0);
  static const Color cardYellow = Color(0xFFFFB300);
  static const Color cardIndigo = Color(0xFF5C6BC0);
  
  // Border Colors
  static Color borderLight = Colors.grey.shade300;
  static const Color borderPrimary = Color(0xFF4CAF50);
  
  // Gradient Colors for Weather
  static const List<Color> gradientClear = [Color(0xFF4CAF50), Color(0xFF81C784)];
  static const List<Color> gradientCloudy = [Color(0xFF66BB6A), Color(0xFF81C784)];
  static const List<Color> gradientRainy = [Color(0xFF2E7D32), Color(0xFF388E3C)];
  static const List<Color> gradientThunder = [Color(0xFF1B5E20), Color(0xFF2E7D32)];
  static const List<Color> gradientSnowy = [Color(0xFF81C784), Color(0xFFA5D6A7)];
  static const List<Color> gradientMisty = [Color(0xFF66BB6A), Color(0xFF81C784)];
  static const List<Color> gradientDefault = [Color(0xFF4CAF50), Color(0xFF2E7D32)];
}
