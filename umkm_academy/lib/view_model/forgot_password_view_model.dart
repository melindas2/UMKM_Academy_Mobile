import 'package:flutter/material.dart';
import 'package:umkm_academy/services/forgot_password_service.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<bool> forgotPassword({required String email}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await ForgotPasswordService.sendResetEmail(email);
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> verifyOtp({required String email, required String otp}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final success = await ForgotPasswordService.verifyOtp(
        email: email,
        otp: otp,
      );
      return success;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await ForgotPasswordService.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
      );
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
