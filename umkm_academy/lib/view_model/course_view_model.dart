import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import '../services/course_service.dart';

class CourseViewModel extends ChangeNotifier {
  List<CourseModel> _courses = [];
  CourseModel? _course;
  bool _isLoading = false;
  String? _error;

  // Getter
  List<CourseModel> get courses => _courses;
  CourseModel? get course => _course;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCourses() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _courses = await CourseService.getCourses();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCourseById(String courseId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _course = await CourseService.getCourseById(courseId);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}