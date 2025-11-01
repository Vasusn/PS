import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../services/ai_service.dart';
import '../services/voice_service.dart';

/// AI Chat Provider
/// Manages chat state, AI interactions, and voice input/output
class AIChatProvider extends ChangeNotifier {
  final AIService _aiService = AIService();
  final VoiceService _voiceService = VoiceService();

  // Chat state
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  bool _isListening = false;
  bool _isSpeaking = false;
  String _partialSpeechText = '';
  String? _error;
  bool _isInitialized = false;
  String _currentLanguage = 'en';

  // Getters
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  bool get isListening => _isListening;
  bool get isSpeaking => _isSpeaking;
  String get partialSpeechText => _partialSpeechText;
  String? get error => _error;
  bool get isInitialized => _isInitialized;
  bool get voiceAvailable => _voiceService.speechAvailable && _voiceService.ttsAvailable;

  /// Initialize AI and Voice services
  Future<void> initialize({String language = 'en'}) async {
    try {
      _currentLanguage = language;
      
      // Initialize AI Service
      await _aiService.initialize();
      
      // Initialize Voice Service
      await _voiceService.initialize();
      await _voiceService.setLanguage(language);
      
      _isInitialized = true;
      _error = null;
      
      // Add welcome message
      _addWelcomeMessage();
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isInitialized = false;
      notifyListeners();
    }
  }

  /// Add welcome message
  void _addWelcomeMessage() {
    final welcomeMessages = {
      'en': 'Hello! I\'m your farming assistant. You can type your questions or use the microphone button to speak. How can I help you today?',
      'hi': 'नमस्ते! मैं आपका कृषि सहायक हूं। आप अपने सवाल टाइप कर सकते हैं या बोलने के लिए माइक बटन का उपयोग कर सकते हैं। मैं आज आपकी कैसे मदद कर सकता हूं?',
      'gu': 'નમસ્તે! હું તમારો ખેતી સહાયક છું. તમે તમારા પ્રશ્નો ટાઇપ કરી શકો છો અથવા બોલવા માટે માઇક્રોફોન બટનનો ઉપયોગ કરી શકો છો. આજે હું તમને કેવી રીતે મદદ કરી શકું?',
    };

    _messages.add(ChatMessage(
      text: welcomeMessages[_currentLanguage] ?? welcomeMessages['en']!,
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  /// Send text message
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || !_isInitialized) return;

    // Add user message
    final userMessage = ChatMessage(
      text: text.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    notifyListeners();

    // Get AI response
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('🤖 [AI Chat] Sending message to AI: $text');
      final response = await _aiService.sendMessage(
        text.trim(),
        language: _getLanguageName(_currentLanguage),
      );
      
      print('✅ [AI Chat] Received response: $response');
      print('📏 [AI Chat] Response length: ${response.length} characters');

      final aiMessage = ChatMessage(
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      );
      _messages.add(aiMessage);
      print('💬 [AI Chat] Added AI message to chat');
    } catch (e) {
      print('❌ [AI Chat] Error: ${e.toString()}');
      _error = 'Failed to get response: ${e.toString()}';
      final errorMessage = ChatMessage(
        text: 'Sorry, I encountered an error. Please try again.',
        isUser: false,
        timestamp: DateTime.now(),
      );
      _messages.add(errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
      print('🔄 [AI Chat] Loading complete, UI updated');
    }
  }

  /// Start voice input
  Future<void> startListening() async {
    if (!_voiceService.speechAvailable || _isListening) return;

    _isListening = true;
    _partialSpeechText = '';
    _error = null;
    notifyListeners();

    try {
      await _voiceService.startListening(
        onResult: (text) {
          _isListening = false;
          _partialSpeechText = '';
          notifyListeners();
          
          // Send the recognized text as a message
          if (text.isNotEmpty) {
            sendMessage(text);
          }
        },
        onPartialResult: (text) {
          _partialSpeechText = text;
          notifyListeners();
        },
      );
    } catch (e) {
      _error = 'Speech recognition error: ${e.toString()}';
      _isListening = false;
      _partialSpeechText = '';
      notifyListeners();
    }
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (_isListening) {
      await _voiceService.stopListening();
      _isListening = false;
      _partialSpeechText = '';
      notifyListeners();
    }
  }

  /// Speak message using TTS
  Future<void> speakMessage(String text) async {
    if (!_voiceService.ttsAvailable || text.isEmpty) return;

    try {
      _isSpeaking = true;
      notifyListeners();
      
      await _voiceService.speak(text);
      
      // Wait for speech to complete
      await Future.delayed(const Duration(milliseconds: 500));
      _isSpeaking = false;
      notifyListeners();
    } catch (e) {
      _isSpeaking = false;
      _error = 'Speech error: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Stop speaking
  Future<void> stopSpeaking() async {
    await _voiceService.stop();
    _isSpeaking = false;
    notifyListeners();
  }

  /// Change language
  Future<void> changeLanguage(String languageCode) async {
    _currentLanguage = languageCode;
    await _voiceService.setLanguage(languageCode);
    notifyListeners();
  }

  /// Get language name for AI context
  String _getLanguageName(String code) {
    switch (code) {
      case 'hi':
        return 'Hindi';
      case 'gu':
        return 'Gujarati';
      default:
        return 'English';
    }
  }

  /// Clear all messages
  void clearMessages() {
    _messages.clear();
    _addWelcomeMessage();
    notifyListeners();
  }

  /// Reset chat session
  void resetChat() {
    _aiService.resetChat();
    clearMessages();
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _aiService.dispose();
    _voiceService.dispose();
    super.dispose();
  }
}
