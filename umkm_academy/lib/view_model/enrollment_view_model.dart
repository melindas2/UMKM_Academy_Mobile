import 'package:flutter/material.dart';
import 'package:umkm_academy/services/progress_service.dart';
import '../services/enrollment_service.dart';

class EnrollmentViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isEnrolled = false;
  String? error;

  Future<void> checkEnrollment(String courseId) async {
    isLoading = true;
    notifyListeners();
    try {
      isEnrolled = await EnrollmentService.isEnrolled(courseId);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> enroll(String courseId) async {
    isLoading = true;
    notifyListeners();
    try {
      await EnrollmentService.enrollCourse(courseId);
      isEnrolled = true;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // unenroll from course
  Future<void> unenroll(BuildContext context, String courseId) async {
    isLoading = true;
    notifyListeners();
    try {
      await EnrollmentService.unenrollCourse(courseId);
      isEnrolled = false;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Berhasil keluar dari kursus")),
      );
    } catch (e) {
      error = e.toString();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal: $e")));
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  bool _isPassed = false;
  String? _certificateUrl;
  bool get isPassed => _isPassed;
  String? get certificateUrl => _certificateUrl;

  Future<void> fetchCourseStatus(String courseId) async {
    try {
      final status = await EnrollmentService.getCourseStatus(courseId);
      debugPrint("=== raw status response: $status ===");
      _isPassed = status['isPassed'] ?? false;
      _certificateUrl = status['certificateUrl'];
      debugPrint("=== isPassed: $_isPassed, certUrl: $_certificateUrl ===");
      notifyListeners();
    } catch (e) {
      debugPrint("Failed to fetch course status: $e");
    }
  }

  bool _isGenerating = false;
  bool get isGenerating => _isGenerating;

  Future<String?> generateCertificate(String courseId) async {
    _isGenerating = true;
    notifyListeners();
    try {
      final url = await EnrollmentService.requestCertificate(courseId);
      _certificateUrl = url;
      notifyListeners();
      return url;
    } catch (e) {
      debugPrint("Certificate generation failed: $e");
      rethrow;
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }

  
}
