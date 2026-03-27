import 'dart:convert';
import 'package:umkm_academy/model/user_profile_model.dart';
import 'api_client.dart';

class UserProfileService {
  /// Get user profile
  static Future<UserProfileModel> getUserProfile() async {
    final response = await ApiClient.get(
      "/studentGetProfile",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
    }

    final body = jsonDecode(response.body);

    return UserProfileModel.fromJson(body["data"]);
  }
}
