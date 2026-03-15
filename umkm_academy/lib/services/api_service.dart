/* import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  //static const String baseUrl = "http://192.168.101.2:3000";

  static Future<void> register({
    required String nib,
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/umkm-academy/studentRegister'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'nib': nib,
          'name': name,
          'email': email,
          'password': password,
          'phone': phoneNumber,
        }),
      );

      /* print('REGISTER RESPONSE - Status: ${response.statusCode}');
      print('REGISTER RESPONSE - Body: ${response.body}'); */

      if (response.statusCode != 201) {
        try {
          final body = jsonDecode(response.body);
          throw Exception(body['message'] ?? 'Registration failed');
        } catch (e) {
          throw Exception('Registration failed: ${response.statusCode} - ${response.body}');
        }
      }
    } catch (e) {
      //print('REGISTER EXCEPTION: $e');
      rethrow;
    }
  }

  static Future<String> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/umkm-academy/studentLogin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    /* print('LOGIN RESPONSE - Status: ${response.statusCode}');
    print('LOGIN RESPONSE - Body: ${response.body}'); */

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Login failed');
    }

    final body = jsonDecode(response.body);
    return body['token'];
  }
} */