import 'package:flutter/material.dart';
import '../services/api_service.dart';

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
      
      token = await Api.login(
        email: email,
        password: password,
      );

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