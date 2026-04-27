import 'package:flutter/material.dart';
import '../model/assessment_model.dart';
import '../services/assessment_service.dart';

class AssessmentViewModel extends ChangeNotifier {
  AssessmentModel? assessment;
  List<QuestionModel> questions = [];
  Map<String, String> answers = {}; // questionId -> selected answer
  bool isLoading = false;
  bool isSubmitted = false;
  int? score;
  bool? pass;
  String? error;

  int currentIndex = 0;

  QuestionModel get currentQuestion => questions[currentIndex];
  bool get isLastQuestion => currentIndex == questions.length - 1;

  Future<void> fetchAssessment(String courseId) async {
    isLoading = true;
    notifyListeners();
    try {
      final data = await AssessmentService.getAssessment(courseId);
      assessment = data['assessment'];
      questions = data['questions'];
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void selectAnswer(String questionId, String answer) {
    answers[questionId] = answer;
    notifyListeners();
  }

  void nextQuestion() {
    if (!isLastQuestion) {
      currentIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (currentIndex > 0) {
      currentIndex--;
      notifyListeners();
    }
  }

  Future<void> submitAssessment(String courseId, String courseName) async {
    if (assessment == null) return;
    /* print("Submitting assessment: ${assessment!.id}");
    print("answers: $answers"); */
    isLoading = true;
    notifyListeners();
    try {
      final result = await AssessmentService.submitAssessment(
        courseId: courseId,
        courseName: courseName,
        assessmentId: assessment!.id,
        answers: answers,
      );
      ///print("Submit result: $result");
      score = result['score'];
      pass = result['pass'];
      isSubmitted = true;
    } catch (e) {
      ///print("Submit error: $e");
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
