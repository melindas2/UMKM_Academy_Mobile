import 'dart:convert';
import 'package:umkm_academy/model/comment_model.dart';
import 'package:umkm_academy/services/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart'; 

class CommentService {
  static Future<List<CommentModel>> fetchComments(
    String courseId,
    String moduleId,
    String materialId,
  ) async {
    final response = await ApiClient.get(
      "/studentGetCommentByMaterial?courseId=$courseId&moduleId=$moduleId&materialId=$materialId"
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch comments");
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
    }

    final body = jsonDecode(response.body);

    final List modulesJson = body["data"];

    return modulesJson.map((json) => CommentModel.fromJson(json)).toList();
  }

  static Future<bool> postComment({
    required String courseId,
    required String moduleId,
    required String materialId,
    required String text,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    print("DEBUG userId: $userId"); // ← add this
print("DEBUG all keys: ${prefs.getKeys()}");
    final response = await ApiClient.post("/studentPostComments", {
      'courseId': courseId,
      'moduleId': moduleId,
      'materialId': materialId,
      'text': text,
      'userId': userId,
    });

    if (response.statusCode != 200) {
  print("STATUS: ${response.statusCode}");
  print("BODY: ${response.body}");
  throw Exception("Failed to fetch comments");
}
    final body = jsonDecode(response.body);
    return body['success'] == true;
  }
}
