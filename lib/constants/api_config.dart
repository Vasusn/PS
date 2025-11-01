/// API Configuration
/// 
/// IMPORTANT: For production, store API keys securely using:
/// 1. Environment variables
/// 2. Flutter secure storage
/// 3. Backend proxy service
/// 
/// Get your FREE Gemini API key at: https://makersuite.google.com/app/apikey
class ApiConfig {
  // Gemini API Configuration
  static const String geminiApiKey = 'AIzaSyCtDMBfG4ygHTJEK2tkDrDYRVm6BoLH2T0';
  
  // Check if API key is configured
  static bool get isGeminiConfigured => 
      geminiApiKey != 'YOUR_GEMINI_API_KEY_HERE' && geminiApiKey.isNotEmpty;
  
  // API endpoints (if needed for future services)
  static const String baseUrl = 'https://api.example.com';
}
