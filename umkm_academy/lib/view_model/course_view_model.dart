import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import 'package:umkm_academy/services/enrollment_service.dart';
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

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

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
      _modules.sort((a, b) => (a.order ?? 9999).compareTo(b.order ?? 9999));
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
    }

    _isLoading = false;
    safeNotify();
  }

  Future<bool> unenrollCourse(String courseId) async {
    try {
      await EnrollmentService.unenrollCourse(courseId);

      _courses.removeWhere((c) => c.id == courseId);

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> fetchUserScore() async {
    _isLoading = true;
    notifyListeners();

    try {
      _courses = await CourseService.getUserScore();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
