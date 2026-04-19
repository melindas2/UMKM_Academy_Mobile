import 'dart:convert';
import '../model/assessment_model.dart';
import 'api_client.dart';

class AssessmentService {
  static Future<Map<String, dynamic>> getAssessment(String courseId) async {
    final response = await ApiClient.get('/getStudentAssessment/$courseId');
  
    if (response.statusCode != 200) throw Exception('Failed to fetch assessment');
    final body = jsonDecode(response.body);
    final assessment = AssessmentModel.fromJson(body['assessment']);
    final questions = (body['questions'] as List)
        .map((q) => QuestionModel.fromJson(q))
        .toList();
    return {'assessment': assessment, 'questions': questions};
  }

  static Future<Map<String, dynamic>> submitAssessment({
    required String courseId,
    required String courseName,
    required String assessmentId,
    required Map<String, String> answers,
  }) async {
    final response = await ApiClient.post('/submitStudentAssessment', {
      'course_name': courseName,
      'course_id': courseId,
      'assessment_id': assessmentId,
      'answers': answers,
    });
    if (response.statusCode != 200) throw Exception('Failed to submit assessment');
    return jsonDecode(response.body);
  }
}