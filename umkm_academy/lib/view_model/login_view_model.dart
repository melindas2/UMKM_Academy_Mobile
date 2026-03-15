import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_client.dart';

class LoginViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  String? token;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();
      
      token = await ApiClient.login(
        email: email,
        password: password,
      );

      /* final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token!); */

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      //print('REGISTER ERROR: $e');
      notifyListeners();
      return false;
    }
  }
}