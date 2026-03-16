import 'dart:convert';
import 'api_client.dart';

class ProgressService {
  static Future<void> postProgress({
    required String courseId,
    required String moduleId,
    required String materialId,
  }) async {
    final response = await ApiClient.post(
      '/umkm-academy/studentPostProgress',
      {
        'course_id': courseId,
        'module_id': moduleId,
        'material_id': materialId,
      },
    );
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to post progress');
    }
  }
}