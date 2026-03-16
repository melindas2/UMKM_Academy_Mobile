class EnrollmentModel {
  final String id;
  final String studentId;
  final String courseId;
  final String enrolledAt;

  EnrollmentModel({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.enrolledAt,
  });

  factory EnrollmentModel.fromJson(Map<String, dynamic> json) {
    return EnrollmentModel(
      id: json['id'] ?? '',
      studentId: json['student_id'] ?? '',
      courseId: json['course_id'] ?? '',
      enrolledAt: json['enrolled_at'] ?? '',
    );
  }
}