import 'dart:convert';

import 'package:umkm_academy/services/api_client.dart';

class ForgotPasswordService {
  static Future<void> sendResetEmail(String email) async {
    final response = await ApiClient.post('/studentForgotPassword', {
      "email": email,
    });

    /* print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}"); */

    if (response.statusCode != 200) {
      throw Exception("Failed to send reset email");
    }
  }

  static Future<bool> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final response = await ApiClient.post('/verifyOtp', {
      "email": email,
      "otp": otp,
    });

    if (response.statusCode == 200) {
      return true;
    } else {
      final body = jsonDecode(response.body);
      throw Exception(body['message']);
    }
  }

  static Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    final response = await ApiClient.post('/resetPassword', {
      "email": email,
      "otp": otp,
      "newPassword": newPassword,
    });

    if (response.statusCode != 200) {
      throw Exception("Failed to reset password");
    }
  }
}
