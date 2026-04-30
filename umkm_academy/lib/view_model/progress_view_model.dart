import 'package:flutter/material.dart';
import '../services/progress_service.dart';

class ProgressViewModel extends ChangeNotifier {
  final Set<String> _pendingCompleted = {};

  bool isAlreadyCompleted(String materialId) {
    return _pendingCompleted.contains(materialId) ||
        completedMaterialIds.contains(materialId);
  }

  Future<void> markCompleted({
    required String courseId,
    required String moduleId,
    required String materialId,
  }) async {
    if (_pendingCompleted.contains(materialId)) return; // already posted
    _pendingCompleted.add(materialId);
    try {
      await ProgressService.postProgress(
        courseId: courseId,
        moduleId: moduleId,
        materialId: materialId,
      );
      completedMaterialIds.add(materialId);
      notifyListeners();
    } catch (e) {
      _pendingCompleted.remove(materialId); // allow retry on failure
      //debugPrint("Failed to mark progress: $e");
    }
  }

  List<String> completedMaterialIds = [];
  bool _isPassed = false;
  String? _certificateUrl;

  // get completed material
  Future<void> fetchCompletedMaterials(String courseId) async {
    //debugPrint("fetchCompletedMaterials called with courseId: $courseId");
    try {
      completedMaterialIds = await ProgressService.getCompletedMaterials(
        courseId,
      );
      //debugPrint("completedMaterialIds: $completedMaterialIds");
      final status = await ProgressService.getCourseStatus(courseId);
      _isPassed = status['isPassed'] ?? false;
      _certificateUrl = status['certificateUrl'];
      notifyListeners();
    } catch (e) {
      //debugPrint("Failed to fetch progress: $e");
    }
  }
}
