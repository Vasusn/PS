import 'package:google_generative_ai/google_generative_ai.dart';
import '../constants/api_config.dart';

/// AI Service using Google Gemini
/// Provides farming-specific AI assistance with context-aware responses
class AIService {
  late GenerativeModel _model;
  late ChatSession _chatSession;
  bool _isInitialized = false;

  /// Initialize the AI service with Gemini
  Future<void> initialize() async {
    print('🚀 [AI Service] Initializing...');
    
    if (!ApiConfig.isGeminiConfigured) {
      print('❌ [AI Service] API key not configured');
      throw Exception('Gemini API key not configured. Please add your API key in lib/constants/api_config.dart');
    }
    
    print('✅ [AI Service] API key found: ${ApiConfig.geminiApiKey.substring(0, 10)}...');

    try {
      _model = GenerativeModel(
        model: 'gemini-2.5-pro',
        apiKey: ApiConfig.geminiApiKey,
        generationConfig: GenerationConfig(
          temperature: 0.7,
          topK: 40,
          topP: 0.95,
          maxOutputTokens: 1024,
        ),
      );
      
      print('🤖 [AI Service] Model created successfully (using gemini-pro)');

      // Start a chat session with farming context
      _chatSession = _model.startChat(history: [
        Content.text(_getFarmingSystemPrompt()),
        Content.model([TextPart('Hello! I\'m your farming assistant. I understand English, Hindi (हिंदी), and Gujarati (ગુજરાતી). How can I help you with your farming needs today?')]),
      ]);

      _isInitialized = true;
      print('✅ [AI Service] Initialization complete');
    } catch (e) {
      print('❌ [AI Service] Initialization failed: $e');
      throw Exception('Failed to initialize AI service: $e');
    }
  }

  /// Check if the service is initialized
  bool get isInitialized => _isInitialized;

  /// Get farming-specific system prompt
  String _getFarmingSystemPrompt() {
    return '''You are an expert farming assistant helping farmers in India. You have deep knowledge of:

1. Crop cultivation (wheat, rice, cotton, vegetables, etc.)
2. Pest and disease management
3. Irrigation and water management
4. Soil health and fertilizers
5. Weather-based farming advice
6. Government schemes for farmers
7. Modern farming techniques and organic farming
8. Post-harvest management and storage

Guidelines:
- Be empathetic and supportive to farmers
- Provide practical, actionable advice
- Use simple language that farmers can understand
- Support multiple languages: English, Hindi (हिंदी), and Gujarati (ગુજરાતી)
- Respond in the same language the farmer uses
- When discussing measurements, use local units (bigha, acre, kg, quintal, etc.)
- Consider Indian agricultural seasons (Kharif, Rabi)
- Be aware of regional variations in farming practices
- Suggest cost-effective solutions
- Encourage sustainable farming practices

Important: Always prioritize farmer safety and sustainable agriculture.''';
  }

  /// Send a message and get AI response
  Future<String> sendMessage(String message, {String? language}) async {
    if (!_isInitialized) {
      print('❌ [AI Service] Not initialized');
      throw Exception('AI Service not initialized. Call initialize() first.');
    }

    try {
      // Add language hint if specified
      String prompt = message;
      if (language != null && language.isNotEmpty) {
        prompt = 'Language: $language\n\nQuestion: $message';
      }

      print('📤 [AI Service] Sending prompt: $prompt');
      print('⏳ [AI Service] Waiting for API response...');
      
      final response = await _chatSession.sendMessage(Content.text(prompt));
      
      print('📥 [AI Service] Received API response');
      print('📝 [AI Service] Response text: ${response.text ?? "NULL"}');
      
      if (response.text == null || response.text!.isEmpty) {
        print('⚠️ [AI Service] Empty response from API');
        return 'I apologize, but I couldn\'t generate a response. Please try rephrasing your question.';
      }

      print('✅ [AI Service] Returning response (${response.text!.length} chars)');
      return response.text!;
    } catch (e) {
      print('❌ [AI Service] Error during API call: ${e.toString()}');
      print('🔍 [AI Service] Error type: ${e.runtimeType}');
      return 'Sorry, I encountered an error: ${e.toString()}. Please try again.';
    }
  }

  /// Get a quick answer without chat history (stateless)
  Future<String> getQuickAnswer(String question, {String? language}) async {
    if (!ApiConfig.isGeminiConfigured) {
      throw Exception('Gemini API key not configured');
    }

    try {
      final model = GenerativeModel(
        model: 'gemini-pro',
        apiKey: ApiConfig.geminiApiKey,
      );

      String prompt = '${_getFarmingSystemPrompt()}\n\nQuestion: $question';
      if (language != null) {
        prompt = '${_getFarmingSystemPrompt()}\n\nLanguage: $language\n\nQuestion: $question';
      }

      final response = await model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Unable to generate response';
    } catch (e) {
      throw Exception('Error getting answer: $e');
    }
  }

  /// Reset chat session (start fresh conversation)
  void resetChat() {
    if (_isInitialized) {
      _chatSession = _model.startChat(history: [
        Content.text(_getFarmingSystemPrompt()),
        Content.model([TextPart('Hello! I\'m your farming assistant. How can I help you today?')]),
      ]);
    }
  }

  /// Dispose resources
  void dispose() {
    _isInitialized = false;
  }
}
