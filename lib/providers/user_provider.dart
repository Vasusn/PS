import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/firestore_service.dart';

class UserProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Get user display name (for use throughout the app)
  String get displayName => _currentUser?.name ?? 'User';
  String get displayEmail => _currentUser?.email ?? '';
  String get displayPhone => _currentUser?.phone ?? '';

  // Load user profile
  Future<void> loadUserProfile(String uid) async {
    _setLoading(true);
    _clearError();

    try {
      final user = await _firestoreService.getUserProfile(uid);
      _currentUser = user;
      notifyListeners();
    } catch (e) {
      _setError('Failed to load user profile: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Stream user profile (real-time updates)
  void streamUserProfile(String uid) {
    _firestoreService.streamUserProfile(uid).listen(
      (user) {
        _currentUser = user;
        notifyListeners();
      },
      onError: (error) {
        _setError('Error streaming user profile: $error');
      },
    );
  }

  // Create user profile
  Future<bool> createUserProfile({
    required String uid,
    required String name,
    required String email,
    String phone = '',
    String address = '',
    String city = '',
    String state = '',
    String pincode = '',
    String gender = 'Male',
    String? profileImageUrl,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final success = await _firestoreService.createUserProfile(
        uid: uid,
        name: name,
        email: email,
        phone: phone,
        address: address,
        city: city,
        state: state,
        pincode: pincode,
        gender: gender,
        profileImageUrl: profileImageUrl,
      );

      if (success) {
        await loadUserProfile(uid);
      }

      return success;
    } catch (e) {
      _setError('Failed to create user profile: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update user profile
  Future<bool> updateUserProfile({
    required String uid,
    String? name,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? pincode,
    String? gender,
    String? profileImageUrl,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final success = await _firestoreService.updateUserProfile(
        uid: uid,
        name: name,
        phone: phone,
        address: address,
        city: city,
        state: state,
        pincode: pincode,
        gender: gender,
        profileImageUrl: profileImageUrl,
      );

      if (success) {
        await loadUserProfile(uid);
      }

      return success;
    } catch (e) {
      _setError('Failed to update user profile: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Clear user data (on logout)
  void clearUserData() {
    _currentUser = null;
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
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
