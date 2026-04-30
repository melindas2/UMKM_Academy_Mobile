import 'dart:convert';
import 'package:flutter/material.dart';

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
    //debugPrint('getSeminarById called with: "$seminarId"'); // ADD THIS
    final response = await ApiClient.get("/studentGetSeminarById/$seminarId");
    //debugPrint('STATUS: ${response.statusCode}');
    //debugPrint('BODY: ${response.body}');


    if (response.statusCode != 200) {
      throw Exception("Failed to fetch seminar");
      /* print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}"); */
    }

    final body = jsonDecode(response.body);
    final seminarJson = body["data"];

    return SeminarModel.fromJson(seminarJson);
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

  // get seminar history
  static Future<List<SeminarModel>> seminarEnrollmentHistory() async {
    final response = await ApiClient.get('/studentSeminarHistory');
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch seminars");
    }

    final body = jsonDecode(response.body);

    final List seminarsJson = body["data"];

    return seminarsJson.map((json) => SeminarModel.fromJson(json)).toList();
  }

  static Future<void> unenrollSeminar(String seminarId) async {
    final response = await ApiClient.delete(
      '/studentSeminarHistory/$seminarId',
    );
    /* print(
      'unenroll status: ${response.statusCode}',
    ); // ← what does it actually return?
    print('unenroll body: ${response.body}'); */
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to unenroll');
    }
  }
}
