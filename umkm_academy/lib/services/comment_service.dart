import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:umkm_academy/model/comment_model.dart';
import 'package:umkm_academy/services/api_client.dart';

class CommentService {
  static Future<List<CommentModel>> fetchComments(
    String courseId,
    String moduleId,
    String materialId,
  ) async {
    final response = await ApiClient.get(
      "/studentGetCommentByMaterial?courseId=$courseId&moduleId=$moduleId&materialId=$materialId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch comments");
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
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
    const storage = FlutterSecureStorage();
    final userId = await storage.read(key: 'userId');
    //print("DEBUG userId: $userId"); // ← add this
    //print("DEBUG all keys: ${prefs.getKeys()}");
    final response = await ApiClient.post("/studentPostComments", {
      'courseId': courseId,
      'moduleId': moduleId,
      'materialId': materialId,
      'text': text,
      'userId': userId,
    });

    if (response.statusCode != 200) {
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
      throw Exception("Failed to fetch comments");
    }
    final body = jsonDecode(response.body);
    return body['success'] == true;
  }

  // Inside CommentService class
  static Future<bool> postReply({
    required String parentCommentId,
    required String text,
  }) async {
    try {
      // Get the userId from secure storage since ApiClient.post handles the token
      const storage = FlutterSecureStorage();
      final userId = await storage.read(key: 'userId');

      final response = await ApiClient.post(
        '/comments/$parentCommentId/replies',
        {'userId': userId, 'text': text},
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      //debugPrint("Service Error: $e");
      return false;
    }
  }

  // Inside CommentService class
  static Future<Map<String, dynamic>> fetchReplies({
    required String commentId,
    int limit = 5,
    int offset = 0,
  }) async {
    try {
      // URL format: /comments/:id/replies?limit=5&offset=0
      final response = await ApiClient.get(
        "/comments/$commentId/replies?limit=$limit&offset=$offset",
      );

      if (response.statusCode != 200) {
        /* print("STATUS: ${response.statusCode}");
        print("BODY: ${response.body}"); */
        throw Exception("Failed to load replies");
      }

      final body = jsonDecode(response.body);
      final List data = body['data'];

      return {
        "replies": data.map((json) => ReplyModel.fromJson(json)).toList(),
        "total": body['total'] ?? 0,
      };
    } catch (e) {
      //debugPrint("Service Error: $e");
      rethrow;
    }
  }
}
