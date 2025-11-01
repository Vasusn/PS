import 'package:flutter/material.dart';

/// Theme constants for Schedule Tasks module
class ScheduleTheme {
  // Primary Colors - Soft green tones
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color lightGreen = Color(0xFF81C784);
  static const Color softGreen = Color(0xFFA5D6A7);
  static const Color paleGreen = Color(0xFFE8F5E9);
  
  // Accent Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF5F5F5);
  static const Color darkGreen = Color(0xFF2E7D32);
  
  // Status Colors
  static const Color upcomingColor = Color(0xFF2196F3);
  static const Color pendingColor = Color(0xFFFF9800);
  static const Color completedColor = Color(0xFF4CAF50);
  static const Color skippedColor = Color(0xFF9E9E9E);
  
  // IoT Status Colors
  static const Color connectedGreen = Color(0xFF4CAF50);
  static const Color offlineRed = Color(0xFFF44336);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Color(0xFFBDBDBD);
  
  // Shadow and Elevation
  static const Color shadowColor = Color(0x1A000000);
  static const double cardElevation = 4.0;
  static const double buttonElevation = 6.0;
  
  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;
  
  // Spacing
  static const double spacingXSmall = 4.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;
  static const double spacingXLarge = 32.0;
  
  // Typography
  static const TextStyle headingLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -0.5,
  );
  
  static const TextStyle headingMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -0.3,
  );
  
  static const TextStyle headingSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: textPrimary,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: textSecondary,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: textLight,
  );
  
  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textLight,
  );
  
  // Button Styles
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryGreen,
    foregroundColor: white,
    elevation: buttonElevation,
    padding: const EdgeInsets.symmetric(
      horizontal: spacingLarge,
      vertical: spacingMedium,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusMedium),
    ),
  );
  
  static ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: white,
    foregroundColor: primaryGreen,
    elevation: 2,
    padding: const EdgeInsets.symmetric(
      horizontal: spacingLarge,
      vertical: spacingMedium,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusMedium),
      side: const BorderSide(color: primaryGreen, width: 1.5),
    ),
  );
  
  // Card Decoration with Neumorphism effect
  static BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(radiusLarge),
    boxShadow: [
      BoxShadow(
        color: shadowColor,
        offset: const Offset(0, 4),
        blurRadius: 12,
        spreadRadius: 0,
      ),
      const BoxShadow(
        color: Color(0x0DFFFFFF),
        offset: Offset(-4, -4),
        blurRadius: 8,
        spreadRadius: 0,
      ),
    ],
  );
  
  // Gradient for buttons
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGreen, lightGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient softGradient = LinearGradient(
    colors: [paleGreen, white],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  // Get status color based on status
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'upcoming':
        return upcomingColor;
      case 'pending':
        return pendingColor;
      case 'completed':
        return completedColor;
      case 'skipped':
        return skippedColor;
      default:
        return textSecondary;
    }
  }
}
