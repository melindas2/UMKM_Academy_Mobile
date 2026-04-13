import 'dart:convert';
import '../model/seminar_model.dart';
import 'api_client.dart';

class SeminarService {
  static Future<List<SeminarModel>> getSeminars() async {
    final response = await ApiClient.get("/studentGetSeminar");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch seminars");
    }

    final body = jsonDecode(response.body);

    final List seminarsJson = body["data"];

    return seminarsJson.map((json) => SeminarModel.fromJson(json)).toList();
  }

  static Future<SeminarModel> getSeminarById(String seminarId) async {
    final response = await ApiClient.get("/studentGetSeminarById/$seminarId");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch seminar");
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
    }

    final body = jsonDecode(response.body);

    return SeminarModel.fromJson(body['data']);
  }

  static Future<void> enrollSeminar(String seminarId) async {
    final response = await ApiClient.post('/studentEnrollSeminar', {
      'seminarId': seminarId,
    });

    if (response.statusCode != 200 && response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Gagal mendaftar seminar');
    }
  }

  static Future<void> enrollToSeminar(String seminarId) async {
    final response = await ApiClient.post('/studentEnrollSeminar', {
      'seminar_id': seminarId,
    });

    if (response.statusCode != 200 && response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Gagal mendaftar seminar');
    }
  }
}
