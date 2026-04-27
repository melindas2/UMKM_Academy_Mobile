import 'dart:convert';
import 'api_client.dart';

class ProgressService {
  static Future<void> postProgress({
    required String courseId,
    required String moduleId,
    required String materialId,
  }) async {
    final response = await ApiClient.post('/studentPostProgress', {
      'course_id': courseId,
      'module_id': moduleId,
      'material_id': materialId,
    });
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to post progress');
    }
  }

  // Get completed materials
  static Future<List<String>> getCompletedMaterials(String courseId) async {
    final response = await ApiClient.get(
      '/studentGetProgress/$courseId',
    );
    /* print("getCompletedMaterials status: ${response.statusCode}");
    print("getCompletedMaterials body: ${response.body}"); */
    if (response.statusCode != 200) return [];
    final body = jsonDecode(response.body);
    final List data = body['data'];
    return data
        .where((p) => p['completed'] == true)
        .map<String>((p) => p['material_id'] as String)
        .toList();
  }

  static Future<Map<String, dynamic>> getCourseStatus(String courseId) async {
    final response = await ApiClient.get('/courseStatus/$courseId');
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return {'isPassed': false, 'certificateUrl': null};
  }

  // NEW: Request Certificate Generation
  
}
