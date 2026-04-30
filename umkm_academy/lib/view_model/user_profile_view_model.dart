import 'dart:io';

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

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void safeNotify() {
    if (!_isDisposed) notifyListeners();
  }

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

  void clearUser() {
    _user = null;
    notifyListeners();
  }

  Future<bool> updateProfile({
    String? name,
    String? nameUsaha,
    String? email,
    String? photoUrl,
    String? nib,
    String? phone,
    String? kotaKabupatenId,
    String? kotaKabupaten,
    String? kecamatanId,
    String? kecamatan,
    String? kelurahanId,
    String? kelurahan,
    File? photoFile,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final updatedUser = await UserProfileService.updateProfile(
        name: name,
        nameUsaha: nameUsaha,
        email: email,
        //photoUrl: photoUrl,
        nib: nib,
        phone: phone,
        kotaKabupatenId: kotaKabupatenId,
        kotaKabupaten: kotaKabupaten,
        kecamatanId: kecamatanId,
        kecamatan: kecamatan,
        kelurahanId: kelurahanId,
        kelurahan: kelurahan,
        photoFile: photoFile,
      );

      // Update local state
      _user = UserProfileModel(
        nib: _user?.nib ?? "",
        name: updatedUser['name'],
        namaUsaha: updatedUser['nama_usaha'] ?? _user?.namaUsaha,
        email: updatedUser['email'],
        phoneNumber: _user?.phoneNumber ?? "",
        level: _user?.level,
        profilePicture: updatedUser['photoUrl'] ?? _user?.profilePicture,
        totalPassed: _user?.totalPassed,
        kotaKabupatenId:
            updatedUser['kota_kabupaten_id']?.toString() ??
            _user?.kotaKabupatenId,
        kotaKabupaten: updatedUser['kota_kabupaten'] ?? _user?.kotaKabupaten,
        kecamatanId:
            updatedUser['kecamatan_id']?.toString() ?? _user?.kecamatanId,
        kelurahanId:
            updatedUser['kelurahan_id']?.toString() ?? _user?.kelurahanId,
        kecamatan: updatedUser['kecamatan'] ?? _user?.kecamatan,
        kelurahan: updatedUser['kelurahan'] ?? _user?.kelurahan,
      );

      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _isLoading = true;
    _error = null;
    safeNotify();

    try {
      final result = await UserProfileService.updatePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      if (result['success'] == true) {
        return true;
      } else {
        _error = result['message'] ?? 'Gagal update password';
        return false;
      }
    } catch (e) {
      _error = 'Terjadi kesalahan jaringan';
      return false;
    } finally {
      _isLoading = false;
      safeNotify();
    }
  }

  List<IncomeModel> _incomeHistory = [];
  bool _isFetchingIncome = false;
  bool _isPostingIncome = false;

  List<IncomeModel> get incomeHistory => _incomeHistory;
  bool get isFetchingIncome => _isFetchingIncome;
  bool get isPostingIncome => _isPostingIncome;

  Future<void> fetchIncome() async {
    _isFetchingIncome = true;
    safeNotify();
    try {
      _incomeHistory = await UserProfileService.getStudentIncome();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isFetchingIncome = false;
      safeNotify();
    }
  }

  Future<bool> postIncome(int amount) async {
    _isPostingIncome = true;
    safeNotify();
    try {
      await UserProfileService.postStudentIncome(amount);
      await fetchIncome(); // refresh history after posting
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isPostingIncome = false;
      safeNotify();
    }
  }
}
