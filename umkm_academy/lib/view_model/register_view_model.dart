import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<bool> register({
    required String nib,
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await Api.register(
        nib: nib,
        name: name,
        email: email,
        phoneNumber: phoneNumber,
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