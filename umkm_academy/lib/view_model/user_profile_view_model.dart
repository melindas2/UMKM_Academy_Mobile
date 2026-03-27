import 'package:flutter/material.dart';
import '../model/user_profile_model.dart';
import '../services/user_profile_service.dart';

class UserProfileViewModel extends ChangeNotifier {
  UserProfileModel? _user;
  bool _isLoading = false;
  String? _error;

  // Getters
  UserProfileModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Fetch user profile
  Future<void> fetchUserProfile() async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await UserProfileService.getUserProfile(); 
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Optional: clear user (for logout)
  void clearUser() {
    _user = null;
    notifyListeners();
  }
}
