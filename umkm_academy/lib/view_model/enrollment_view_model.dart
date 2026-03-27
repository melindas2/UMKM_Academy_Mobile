import 'package:flutter/material.dart';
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
}
