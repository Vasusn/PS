import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    // Listen to auth state changes
    _authService.authStateChanges.listen((User? user) {
      _user = user;
      notifyListeners();
    });
    
    // Initialize with current user
    _user = _authService.currentUser;
  }

  // Sign up
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.signUpWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
    );

    _setLoading(false);

    if (result.success) {
      _user = result.user;
      notifyListeners();
      return true;
    } else {
      _setError(result.message);
      return false;
    }
  }

  // Sign in
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    _setLoading(false);

    if (result.success) {
      _user = result.user;
      notifyListeners();
      return true;
    } else {
      _setError(result.message);
      return false;
    }
  }

  // Sign out
  Future<bool> signOut() async {
    _setLoading(true);
    _clearError();

    final result = await _authService.signOut();

    _setLoading(false);

    if (result.success) {
      _user = null;
      notifyListeners();
      return true;
    } else {
      _setError(result.message);
      return false;
    }
  }

  // Reset password
  Future<bool> resetPassword({required String email}) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.resetPassword(email: email);

    _setLoading(false);

    if (!result.success) {
      _setError(result.message);
    }

    return result.success;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
