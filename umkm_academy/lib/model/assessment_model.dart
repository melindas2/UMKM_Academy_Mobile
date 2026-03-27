class AssessmentModel {
  final String id;
  final String courseId;
  final String courseName;
  final int minimumPassingScore;
  final int totalQuestion;

  AssessmentModel({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.minimumPassingScore,
    required this.totalQuestion,
  });

  factory AssessmentModel.fromJson(Map<String, dynamic> json) {
    return AssessmentModel(
      id: json['id'] ?? '',
      courseId: json['course_id'] ?? '',
      courseName: json['course_name'] ?? '',
      minimumPassingScore: json['minimum_passing_score'] ?? 0,
      totalQuestion: json['total_question'] ?? 0,
    );
  }
}

class QuestionModel {
  final String id;
  final String question;
  final String correctAnswer;
  final List<String> options;

  QuestionModel({
    required this.id,
    required this.question,
    required this.correctAnswer,
    required this.options,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      correctAnswer: json['correct_answer'] ?? '',
      options: List<String>.from(json['options'] ?? []),
    );
  }
}