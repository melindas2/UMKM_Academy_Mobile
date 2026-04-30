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
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await ApiClient.register(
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