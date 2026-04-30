// register_view_model.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:umkm_academy/services/api_client.dart';

class RegisterViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  Map<String, String> fieldErrors = {};

  Future<bool> register({
    required String nib,
    required String name,
    required String namaUsaha,
    required String email,
    required String phoneNumber,
    required String password,
    required String kotaKabupatenId,
    required String kotaKabupaten,
    required String kecamatanId,
    required String kecamatan,
    required String kelurahanId,
    required String kelurahan,
  }) async {
    isLoading = true;
    errorMessage = null;
    fieldErrors = {};
    notifyListeners();

    try {
      final response = await ApiClient.register(
        nib: nib,
        name: name,
        namaUsaha: namaUsaha,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        kotaKabupatenId: kotaKabupatenId,
        kotaKabupaten: kotaKabupaten,
        kecamatanId: kecamatanId,
        kelurahanId: kelurahanId,
        kecamatan: kecamatan,
        kelurahan: kelurahan,
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 201) {
        isLoading = false;
        notifyListeners();
        return true;
      }

      // Zod field-level errors
      if (response.statusCode == 400 && body['errors'] != null) {
        final errors = body['errors'] as List;
        for (final e in errors) {
          final field = (e['path'] as List).isNotEmpty
              ? e['path'][0].toString()
              : 'general';
          fieldErrors[field] = e['message'];
        }
      }

      // General message e.g. "Email already registered"
      errorMessage = body['message'] ?? 'Registrasi gagal';

      isLoading = false;
      notifyListeners();
      return false;

    } catch (e) {
      isLoading = false;
      errorMessage = 'Terjadi kesalahan. Coba lagi.';
      notifyListeners();
      return false;
    }
  }
}