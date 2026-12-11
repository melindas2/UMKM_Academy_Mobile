import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  static final String baseUrl =
    dotenv.env['API_BASE_URL'] ?? '';

  static Future<Map<String, String>> _headers() async {
    const storage = FlutterSecureStorage();
    final token = await storage.read(key: 'token');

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

  static Future<http.Response> multipart(
    String endpoint, {
    Map<String, String>? fields,
    File? file,
    String fileField = 'photo',
  }) async {
    const storage = FlutterSecureStorage();
    final token = await storage.read(key: 'token');

    final uri = Uri.parse('$baseUrl$endpoint');
    final request = http.MultipartRequest('PUT', uri);

    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    if (fields != null) {
      request.fields.addAll(fields);
    }

    if (file != null) {
      request.files.add(
        await http.MultipartFile.fromPath(fileField, file.path),
      );
    }

    final streamed = await request.send();
    return await http.Response.fromStream(streamed);
  }

  static Future<http.Response> delete(String endpoint) async {
    return await http.delete(
      Uri.parse("$baseUrl$endpoint"),
      headers: await _headers(),
    );
  }

  // Login method
  static Future<String> login({
    required String credential,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/studentLogin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
      'credential': credential,
      'password': password,
    }),
    );

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Login failed');
    }

    final body = jsonDecode(response.body);

    const storage = FlutterSecureStorage();
    //final prefs = await SharedPreferences.getInstance();
    await storage.write(key: 'token', value: body['token']);
    await storage.write(key: 'userId', value: body['user']['id']);
    await storage.write(key: 'userName', value: body['user']['name']);
    await storage.write(key: 'userEmail', value: body['user']['email']);

    return body['token'];
  }

  /* static Future<bool> verifyToken() async {
    try {
      final response = await get('/studentVerifyToken');
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  } */

 static Future<bool> verifyToken() async {
  try {
    final response = await get(
      '/studentVerifyToken',
    ).timeout(const Duration(seconds: 10));

    return response.statusCode == 200;
  } catch (e) {
    //print("Verify token error: $e");
    return false;
  }
}

  // Register method
  // api_client.dart

static Future<http.Response> register({
  required String nib,
  required String name,
  required String namaUsaha,
  required String email,
  required String phoneNumber,
  required String password,
  required String provinsi,
  //required String kotaKabupatenId,
  required String kotaKabupaten,
  //required String kecamatanId,
  //required String kelurahanId,
  required String kecamatan,
  required String kelurahan,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/studentRegister'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'nib': nib,
      'name': name,
      'nama_usaha': namaUsaha,
      'email': email,
      'password': password,
      'phone': phoneNumber,
      // 'kota_kabupaten_id': kotaKabupatenId,
      'provinsi': provinsi,
      'kota_kabupaten': kotaKabupaten,
      // 'kecamatan_id': kecamatanId,
      // 'kelurahan_id': kelurahanId,
      'kecamatan': kecamatan,
      'kelurahan': kelurahan,
    }),
  );

  //print("STATUS: ${response.statusCode}");
  //print("BODY: ${response.body}");

  return response; // ← just return it, let ViewModel handle errors
}
}
