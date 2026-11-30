// lib/src/Api/AuthApi.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart';           // ✅ Sahi relative path
import '../Api/authentication.dart';

class AuthApi {
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final res = await http.post(
      Uri.parse(ApiUrls.login),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    Map<String, dynamic> data;
    try {
      data = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      data = {'detail': 'Server error (${res.statusCode})'};
    }

    if (res.statusCode == 200) {
      await AuthManager.saveSession(data);
    }
    data['_status'] = res.statusCode;
    return data;
  }

  static Future<void> logout() async {
    // optional: backend logout call
    try {
      await http.post(Uri.parse(ApiUrls.logout), headers: AuthManager.headers());
    } catch (_) {}
    await AuthManager.clearSession();
  }


    static Future<Map<String, dynamic>> register(String username, String email, String password) async {
    final res = await http.post(
      Uri.parse(ApiUrls.register),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'email': email, 'password': password}),
    );

    Map<String, dynamic> data;
    try {
      data = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      data = {'error': 'Server error (${res.statusCode})'};
    }

    if (res.statusCode == 201) {
      await AuthManager.saveSession(data); // Auto login
    }
    data['_status'] = res.statusCode;
    return data;
  }
}