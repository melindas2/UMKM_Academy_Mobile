import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:umkm_academy/model/user_profile_model.dart';
import 'api_client.dart';

class UserProfileService {
  /// Get user profile
  static Future<UserProfileModel> getUserProfile() async {
    final response = await ApiClient.get("/studentGetProfile");
    //debugPrint('PROFILE RAW BODY: ${response.body}');

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
    }

    final body = jsonDecode(response.body);
    /* debugPrint(
      'raw totalPassed from API: ${body["data"]["totalPassed"]} (${body["data"]["totalPassed"].runtimeType})',
    ); */

    return UserProfileModel.fromJson(body["data"]);
  }

  static Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? nameUsaha,
    String? email,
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
    final fields = <String, String>{
      if (name != null) 'name': name,
      if (nameUsaha != null) 'nama_usaha': nameUsaha,
      if (email != null) 'email': email,
      if (nib != null) 'nib': nib,
      if (phone != null) 'phone': phone,
      if (kecamatanId != null) 'kecamatan_id': kecamatanId,
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (kelurahanId != null) 'kelurahan_id': kelurahanId,
      if (kelurahan != null) 'kelurahan': kelurahan,
      if (kotaKabupatenId != null) 'kota_kabupaten_id': kotaKabupatenId,
      if (kotaKabupaten != null) 'kota_kabupaten': kotaKabupaten,
    };

    final response = await ApiClient.multipart(
      '/studentUpdateProfile',
      fields: fields,
      file: photoFile,
    );
    /* print('status: ${response.statusCode}');
    print('body: ${response.body}'); */
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Update failed');
    }

    final body = jsonDecode(response.body);
    const storage = FlutterSecureStorage();

    if (name != null) {
      await storage.write(key: 'userName', value: body['user']['name']);
    }
    if (email != null) {
      await storage.write(key: 'userEmail', value: body['user']['email']);
    }
    if (photoFile != null) {
      await storage.write(
        key: 'photoUrl',
        value: body['user']['photoUrl'] ?? '',
      );
    }

    return body['user'];
  }

  static Future<Map<String, dynamic>> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await ApiClient.put('/studentChangePassword', {
      'old_password': currentPassword,
      'new_password': newPassword,
    });

    final body = jsonDecode(response.body);

    if (response.statusCode != 200) {
      return {
      'success': false,
      'message': body['message'] ?? 'Password salah',
    };
    }

     return {
    'success': true,
    'message': 'Password berhasil diubah',
  };
  }

  static Future<List<IncomeModel>> getStudentIncome() async {
    final response = await ApiClient.get("/studentGetIncome");
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch income");
    }
    final body = jsonDecode(response.body);
    final List data = body["data"];
    return data.map((e) => IncomeModel.fromJson(e)).toList();
  }

  static Future<void> postStudentIncome(int income) async {
    final response = await ApiClient.post("/studentPostIncome", {
      "income": income,
    });
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['error'] ?? 'Failed to post income');
    }
  }
}
