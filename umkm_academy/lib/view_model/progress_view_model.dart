import 'package:flutter/material.dart';
import '../services/progress_service.dart';

class ProgressViewModel extends ChangeNotifier {
  bool isCompleted = false;

  Future<void> markCompleted({
    required String courseId,
    required String moduleId,
    required String materialId,
  }) async {
    if (isCompleted) return; // prevent duplicate calls
    try {
      await ProgressService.postProgress(
        courseId: courseId,
        moduleId: moduleId,
        materialId: materialId,
      );
      isCompleted = true;
      notifyListeners();
    } catch (e) {
      debugPrint("Failed to mark progress: $e");
    }
  }
}