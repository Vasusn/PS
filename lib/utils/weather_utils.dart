import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class WeatherUtils {
  /// Get weather icon based on condition
  static IconData getWeatherIcon(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('clear')) {
      return Icons.wb_sunny;
    } else if (condition.contains('cloud')) {
      return Icons.cloud;
    } else if (condition.contains('rain')) {
      return Icons.thunderstorm;
    } else if (condition.contains('drizzle')) {
      return Icons.grain;
    } else if (condition.contains('thunder')) {
      return Icons.flash_on;
    } else if (condition.contains('snow')) {
      return Icons.ac_unit;
    } else if (condition.contains('mist') || condition.contains('fog')) {
      return Icons.cloud_queue;
    } else {
      return Icons.wb_cloudy;
    }
  }
  
  /// Get gradient colors based on weather condition
  static List<Color> getGradientColors(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('clear')) {
      return AppColors.gradientClear;
    } else if (condition.contains('cloud')) {
      return AppColors.gradientCloudy;
    } else if (condition.contains('rain') || condition.contains('drizzle')) {
      return AppColors.gradientRainy;
    } else if (condition.contains('thunder')) {
      return AppColors.gradientThunder;
    } else if (condition.contains('snow')) {
      return AppColors.gradientSnowy;
    } else if (condition.contains('mist') || condition.contains('fog')) {
      return AppColors.gradientMisty;
    } else {
      return AppColors.gradientDefault;
    }
  }
}
