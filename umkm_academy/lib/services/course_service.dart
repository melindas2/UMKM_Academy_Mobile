import 'dart:convert';
import '../model/course_model.dart';
import 'api_client.dart';

class CourseService {
  /// Get All Courses
  static Future<List<CourseModel>> getCourses() async {
    final response = await ApiClient.get("/umkm-academy/studentGetCourse");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch courses");
    }

    final body = jsonDecode(response.body);

    final List coursesJson = body["data"];

    return coursesJson.map((json) => CourseModel.fromJson(json)).toList();
  }

  /// Get Course By ID
  static Future<CourseModel> getCourseById(String courseId) async {
    final response = await ApiClient.get(
      "/umkm-academy/studentGetCourseById/$courseId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
    }

    final body = jsonDecode(response.body);

    return CourseModel.fromJson(body);
  }

  /// Get Module By course ID
  static Future<List<ModuleModel>> getModuleByCourseId(String courseId) async {
    final response = await ApiClient.get(
      "/umkm-academy/studentGetModule/$courseId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
    }

    final body = jsonDecode(response.body);

    final List modulesJson = body["data"];

    return modulesJson.map((json) => ModuleModel.fromJson(json)).toList();
  }

  // POST material progress
  static Future<List<ModuleModel>> postMaterialProgress(String courseId) async {
    final response = await ApiClient.get(
      "/umkm-academy/studentGetModule/$courseId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
    }

    final body = jsonDecode(response.body);

    final List modulesJson = body["data"];

    return modulesJson.map((json) => ModuleModel.fromJson(json)).toList();
  }
}
