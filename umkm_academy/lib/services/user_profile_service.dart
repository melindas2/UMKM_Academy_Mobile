import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:umkm_academy/model/user_profile_model.dart';
import 'api_client.dart';

class UserProfileService {
  /// Get user profile
  static Future<UserProfileModel> getUserProfile() async {
    final response = await ApiClient.get("/studentGetProfile");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
    }

    final body = jsonDecode(response.body);

    return UserProfileModel.fromJson(body["data"]);
  }

  static Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? email,
    String? photoUrl,
  }) async {
    final response = await ApiClient.put('/studentUpdateProfile', {
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (photoUrl != null) 'photoUrl': photoUrl,
    });

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Update failed');
    }

    final body = jsonDecode(response.body);

    // update SharedPreferences with new values
    final prefs = await SharedPreferences.getInstance();
    if (name != null) await prefs.setString('userName', body['user']['name']);
    if (email != null)
      await prefs.setString('userEmail', body['user']['email']);
    if (photoUrl != null)
      await prefs.setString('photoUrl', body['user']['photoUrl'] ?? '');

    return body['user'];
  }
}
