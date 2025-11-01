class AppConstants {
  // API Configuration
  static const String weatherApiKey = '379803100d4eb2e944f3d29d27b144aa'; // Replace with your key
  static const String weatherApiBaseUrl = 'https://api.openweathermap.org/data/2.5';
  
  // Weather API Endpoints
  static const String weatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';
  
  // App Configuration
  static const String appTitle = 'Prithvi Sahay';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String languageKey = 'selected_language';
  static const String userProfileKey = 'user_profile';
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);
  
  // Dimensions
  static const double borderRadius = 12.0;
  static const double borderRadiusLarge = 20.0;
  static const double cardElevation = 2.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Weather Constants
  static const int maxForecastDays = 5;
  static const double defaultVisibility = 10000.0;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int minNameLength = 3;
  static const int pincodeLength = 6;
}
