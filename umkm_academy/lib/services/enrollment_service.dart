import 'dart:convert';
import 'package:umkm_academy/model/enrollment_model.dart';

import 'api_client.dart';

class EnrollmentService {
  // Enroll in a course
  static Future<void> enrollCourse(String courseId) async {
    final response = await ApiClient.post('/umkm-academy/enroll', {
      'course_id': courseId,
    });
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to enroll');
    }
  }

  // Check if enrolled
  static Future<bool> isEnrolled(String courseId) async {
    final response = await ApiClient.get(
      '/enrollment-status/$courseId',
    );
    if (response.statusCode != 200) return false;
    final body = jsonDecode(response.body);
    return body['enrolled'] ?? false;
  }

  // Get my enrolled courses
  static Future<List<EnrollmentModel>> getEnrolledCourses() async {
    final response = await ApiClient.get('/umkm-academy/my-courses');
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch enrolled courses');
    }
    final body = jsonDecode(response.body);
    final List data = body['data'];
    return data.map((json) => EnrollmentModel.fromJson(json)).toList();
  }

  // unenroll student
  static Future<void> unenrollCourse(String courseId) async {
    final response = await ApiClient.delete('/unenroll/$courseId');
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to unenroll');
    }
  }
}
