import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Collection reference
  CollectionReference get _usersCollection => _firestore.collection('users');

  // Create or update user profile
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
    try {
      final now = DateTime.now();
      final userData = {
        'name': name,
        'email': email,
        'phone': phone,
        'address': address,
        'city': city,
        'state': state,
        'pincode': pincode,
        'gender': gender,
        'profileImageUrl': profileImageUrl,
        'createdAt': Timestamp.fromDate(now),
        'updatedAt': Timestamp.fromDate(now),
      };

      await _usersCollection.doc(uid).set(userData, SetOptions(merge: true));
      return true;
    } catch (e) {
      print('Error creating user profile: $e');
      return false;
    }
  }

  // Get user profile
  Future<UserModel?> getUserProfile(String uid) async {
    try {
      final doc = await _usersCollection.doc(uid).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting user profile: $e');
      return null;
    }
  }

  // Stream user profile (real-time updates)
  Stream<UserModel?> streamUserProfile(String uid) {
    return _usersCollection.doc(uid).snapshots().map((doc) {
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    });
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
    try {
      final updates = <String, dynamic>{
        'updatedAt': Timestamp.fromDate(DateTime.now()),
      };

      if (name != null) updates['name'] = name;
      if (phone != null) updates['phone'] = phone;
      if (address != null) updates['address'] = address;
      if (city != null) updates['city'] = city;
      if (state != null) updates['state'] = state;
      if (pincode != null) updates['pincode'] = pincode;
      if (gender != null) updates['gender'] = gender;
      if (profileImageUrl != null) updates['profileImageUrl'] = profileImageUrl;

      await _usersCollection.doc(uid).update(updates);
      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }

  // Delete user profile
  Future<bool> deleteUserProfile(String uid) async {
    try {
      await _usersCollection.doc(uid).delete();
      return true;
    } catch (e) {
      print('Error deleting user profile: $e');
      return false;
    }
  }

  // Check if user profile exists
  Future<bool> userProfileExists(String uid) async {
    try {
      final doc = await _usersCollection.doc(uid).get();
      return doc.exists;
    } catch (e) {
      print('Error checking user profile: $e');
      return false;
    }
  }
}
