import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:umkm_academy/model/enrollment_model.dart';

import 'api_client.dart';

class EnrollmentService {
  // Enroll in a course
  static Future<void> enrollCourse(String courseId) async {
    final response = await ApiClient.post('/enroll', {'course_id': courseId});
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to enroll');
    }
  }

  // Check if enrolled
  static Future<bool> isEnrolled(String courseId) async {
    final response = await ApiClient.get('/enrollment-status/$courseId');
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

  static Future<EnrollmentModel?> getEnrollment(String courseId) async {
    try {
      final response = await ApiClient.get('/enrollment-status/$courseId');

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        // Ensure your backend sends the full enrollment object in the 'data' key
        // or directly in the body. Adjust based on your Node.js response.
        if (body['enrolled'] == true && body['data'] != null) {
          return EnrollmentModel.fromJson(body['data']);
        }
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching enrollment: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>> getCourseStatus(String courseId) async {
    final response = await ApiClient.get('/courseStatus/$courseId');
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return {'isPassed': false, 'certificateUrl': null};
  }

  static Future<String> requestCertificate(String courseId) async {
    final response = await ApiClient.post('/requestCertificate', {
      'course_id': courseId,
    });
    debugPrint("requestCertificate status: ${response.statusCode}");
    debugPrint("requestCertificate body: ${response.body}"); // ✅ see real error
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['url'];
    } else {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Gagal membuat sertifikat');
    }
  }
}
