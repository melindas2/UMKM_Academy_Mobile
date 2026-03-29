import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  static const String baseUrl =
      "http://192.168.101.4:3000/umkm-academy/student";

  static Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  static Future<http.Response> get(String endpoint) async {
    return await http.get(
      Uri.parse("$baseUrl$endpoint"),
      headers: await _headers(),
    );
  }

  static Future<http.Response> post(String endpoint, dynamic body) async {
    return await http.post(
      Uri.parse("$baseUrl$endpoint"),
      headers: await _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> put(String endpoint, dynamic body) async {
    return await http.put(
      Uri.parse("$baseUrl$endpoint"),
      headers: await _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> delete(String endpoint) async {
    return await http.delete(
      Uri.parse("$baseUrl$endpoint"),
      headers: await _headers(),
    );
  }

  // Login method
  static Future<String> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/studentLogin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Login failed');
    }

    final body = jsonDecode(response.body);

    // Save token in SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', body['token']);
    await prefs.setString('userId', body['user']['id']);
    await prefs.setString('userName', body['user']['name']);
    await prefs.setString('userEmail', body['user']['email']);

    return body['token'];
  }

  static Future<bool> verifyToken() async {
    try {
      final response = await get('/studentVerifyToken');
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // Register method
  static Future<void> register({
    required String nib,
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/studentRegister'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nib': nib,
        'name': name,
        'email': email,
        'password': password,
        'phone': phoneNumber,
      }),
    );

    if (response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Registration failed');
    }
  }
}
