import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

/// Voice Service for Speech-to-Text and Text-to-Speech
/// Supports multiple languages including English, Hindi, and Gujarati
class VoiceService {
  // Speech to Text
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _speechAvailable = false;
  
  // Text to Speech
  final FlutterTts _tts = FlutterTts();
  bool _ttsAvailable = false;

  // State
  bool _isListening = false;
  bool _isSpeaking = false;
  String _currentLanguageCode = 'en-US';

  // Getters
  bool get isListening => _isListening;
  bool get isSpeaking => _isSpeaking;
  bool get speechAvailable => _speechAvailable;
  bool get ttsAvailable => _ttsAvailable;

  /// Initialize voice service
  Future<bool> initialize() async {
    try {
      // Initialize Speech to Text
      _speechAvailable = await _speech.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            _isListening = false;
          }
        },
        onError: (error) {
          print('Speech recognition error: $error');
          _isListening = false;
        },
      );

      // Initialize Text to Speech
      await _tts.setVolume(1.0);
      await _tts.setSpeechRate(0.5);
      await _tts.setPitch(1.0);
      
      _tts.setStartHandler(() {
        _isSpeaking = true;
      });
      
      _tts.setCompletionHandler(() {
        _isSpeaking = false;
      });
      
      _tts.setErrorHandler((msg) {
        print('TTS error: $msg');
        _isSpeaking = false;
      });

      _ttsAvailable = true;

      return _speechAvailable && _ttsAvailable;
    } catch (e) {
      print('Voice service initialization error: $e');
      return false;
    }
  }

  /// Set language for speech recognition and TTS
  Future<void> setLanguage(String languageCode) async {
    _currentLanguageCode = _getLanguageCode(languageCode);
    
    // Set TTS language
    await _tts.setLanguage(_currentLanguageCode);
  }

  /// Convert app locale to speech language code
  String _getLanguageCode(String locale) {
    switch (locale) {
      case 'en':
        return 'en-US';
      case 'hi':
        return 'hi-IN';
      case 'gu':
        return 'gu-IN';
      default:
        return 'en-US';
    }
  }



  /// Start listening for speech input
  Future<String?> startListening({
    required Function(String) onResult,
    required Function(String) onPartialResult,
  }) async {
    if (!_speechAvailable || _isListening) {
      return null;
    }

    try {
      _isListening = true;
      
      await _speech.listen(
        onResult: (result) {
          if (result.finalResult) {
            onResult(result.recognizedWords);
            _isListening = false;
          } else {
            onPartialResult(result.recognizedWords);
          }
        },
        localeId: _currentLanguageCode,
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        cancelOnError: true,
        listenMode: stt.ListenMode.confirmation,
      );

      return null;
    } catch (e) {
      _isListening = false;
      return 'Error: ${e.toString()}';
    }
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (_isListening) {
      await _speech.stop();
      _isListening = false;
    }
  }

  /// Speak text using TTS
  Future<void> speak(String text) async {
    if (!_ttsAvailable || text.isEmpty) return;

    try {
      // Stop any ongoing speech
      await stop();
      
      // Speak the text
      await _tts.speak(text);
    } catch (e) {
      print('TTS speak error: $e');
    }
  }

  /// Stop speaking
  Future<void> stop() async {
    if (_isSpeaking) {
      await _tts.stop();
      _isSpeaking = false;
    }
  }

  /// Pause speaking
  Future<void> pause() async {
    if (_isSpeaking) {
      await _tts.pause();
    }
  }

  /// Get available languages for speech recognition
  Future<List<String>> getAvailableLanguages() async {
    if (!_speechAvailable) return [];
    
    try {
      final locales = await _speech.locales();
      return locales.map((locale) => locale.localeId).toList();
    } catch (e) {
      print('Error getting languages: $e');
      return [];
    }
  }

  /// Get available voices for TTS
  Future<List<dynamic>> getAvailableVoices() async {
    if (!_ttsAvailable) return [];
    
    try {
      final voices = await _tts.getVoices;
      return voices;
    } catch (e) {
      print('Error getting voices: $e');
      return [];
    }
  }

  /// Set speech rate (0.0 to 1.0)
  Future<void> setSpeechRate(double rate) async {
    await _tts.setSpeechRate(rate.clamp(0.0, 1.0));
  }

  /// Set pitch (0.5 to 2.0)
  Future<void> setPitch(double pitch) async {
    await _tts.setPitch(pitch.clamp(0.5, 2.0));
  }

  /// Set volume (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    await _tts.setVolume(volume.clamp(0.0, 1.0));
  }

  /// Check if language is supported
  Future<bool> isLanguageSupported(String languageCode) async {
    try {
      final languages = await getAvailableLanguages();
      return languages.contains(_getLanguageCode(languageCode));
    } catch (e) {
      return false;
    }
  }

  /// Dispose resources
  void dispose() {
    _speech.stop();
    _tts.stop();
  }
}
