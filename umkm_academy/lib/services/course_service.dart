import 'dart:convert';
import '../model/course_model.dart';
import 'api_client.dart';

class CourseService {
  /// Get All Courses
  static Future<List<CourseModel>> getCourses() async {
    final response = await ApiClient.get("/studentGetCourse");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch courses");
    }

    final body = jsonDecode(response.body);

    final List coursesJson = body["data"];

    return coursesJson.map((json) => CourseModel.fromJson(json)).toList();
  }

  static Future<List<CourseModel>> getUserScore() async {
    final response = await ApiClient.get("/studentGetScore");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
    }

    final body = jsonDecode(response.body);

    final List coursesJson = body["data"];

    return coursesJson.map((json) => CourseModel.fromJson(json)).toList();
  }

  /// Get Course By ID
  static Future<CourseModel> getCourseById(String courseId) async {
    final response = await ApiClient.get(
      "/studentGetCourseById/$courseId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
    }

    final body = jsonDecode(response.body);

    return CourseModel.fromJson(body);
  }

  /// Get Module By course ID
  // Inside CourseService.dart

static Future<List<ModuleModel>> getModuleByCourseId(String courseId) async {
  final response = await ApiClient.get("/studentGetModule/$courseId");

  if (response.statusCode != 200) {
    throw Exception("Failed to fetch modules");
  }

  final body = jsonDecode(response.body);

  // FIX: Access body["data"]["modules"] instead of just body["data"]
  final List modulesJson = body["data"]["modules"] ?? []; 

  return modulesJson.map((json) => ModuleModel.fromJson(json)).toList();
}

  // POST material progress
  static Future<List<ModuleModel>> postMaterialProgress(String courseId) async {
    final response = await ApiClient.get(
      "/studentGetModule/$courseId",
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch course");
    }

    final body = jsonDecode(response.body);

    final List modulesJson = body["data"];

    return modulesJson.map((json) => ModuleModel.fromJson(json)).toList();
  }

  static Future<List<CourseModel>> getCourseHistory() async {
    final response = await ApiClient.get("/my-courses");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch courses");
    }

    final body = jsonDecode(response.body);

    final List coursesJson = body["data"];

    return coursesJson.map((json) => CourseModel.fromJson(json)).toList();
  }
}