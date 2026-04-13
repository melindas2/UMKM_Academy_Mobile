class ProgressModel {
  final String id;
  final String studentId;
  final String? courseId;
  final String? moduleId;
  final String? materialId;
  final bool completed;
  final String? completedAt;

  ProgressModel({
    required this.id,
    required this.studentId,
    this.courseId,
    this.moduleId,
    required this.materialId,
    required this.completed,
    this.completedAt,
  });

  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    return ProgressModel(
      id: json['_id'] ?? '',
      studentId: json['student_id'] ?? '',
      courseId: json['course_id'] ?? '',
      moduleId: json['module_id'] ?? '',
      materialId: json['material_id'] ?? '',
      completed: json['completed'] ?? false,
      completedAt: json['completed_at']?.isEmpty == true 
          ? null 
          : json['completed_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'student_id': studentId,
      'course_id': courseId,
      'module_id': moduleId,
      'material_id': materialId,
      'completed': completed,
      'completed_at': completedAt ?? '',
    };
  }
}

class CourseProgressSummary {
  final bool isPassed;
  final String? certificateUrl;
  final List<String> completedMaterialIds;

  CourseProgressSummary({
    required this.isPassed,
    this.certificateUrl,
    required this.completedMaterialIds,
  });
}