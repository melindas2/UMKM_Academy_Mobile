import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import '../services/course_service.dart';

class CourseViewModel extends ChangeNotifier {
  List<CourseModel> _courses = [];
  CourseModel? _course;
  bool _isLoading = false;
  String? _error;

  // modules setter getter
  List<ModuleModel> _modules = [];
  List<ModuleModel> get modules => _modules;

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
  
  Future<void> fetchModuleByCourseId(String courseId) async {
    _isLoading = true;
    _error = null;
    
    notifyListeners();

    try {
      _modules = await CourseService.getModuleByCourseId(courseId);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCoursesHistory() async {
    _isLoading = true;
    _error = null;
    _courses = [];
    notifyListeners();

    try {
      final results = await CourseService.getCourseHistory();
      _courses = results;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    _isLoading = false;
    notifyListeners();
  }
}