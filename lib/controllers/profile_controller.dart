import 'package:flutter/material.dart';
import 'package:jewellery_store/models/user_profile.dart';

class ProfileController extends ChangeNotifier {
  // Private constructor for Singleton pattern
  ProfileController._internal();

  // The single shared instance of the controller
  static final ProfileController _instance = ProfileController._internal();

  // Factory constructor that returns the shared instance
  factory ProfileController() => _instance;

  // The single mutable user profile object initialized with default dummy values
  final UserProfile _profile = UserProfile(
    name: 'Soni Guest',
    mobile: '9876543210',
    age: '28',
    address: '123, Gold Mansion, Palace Road, Mumbai, Maharashtra - 400001',
  );

  // Expose the profile
  UserProfile get profile => _profile;

  // Method to update user profile and notify listeners
  void updateProfile({
    required String name,
    required String mobile,
    required String age,
    required String address,
  }) {
    _profile.name = name;
    _profile.mobile = mobile;
    _profile.age = age;
    _profile.address = address;
    notifyListeners();
  }
}
