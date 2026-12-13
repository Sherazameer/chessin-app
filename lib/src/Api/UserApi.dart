// lib/src/Api/UserApi.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart'; // ✅ Sahi relative path
import 'authentication.dart';

class UserApi {
  static Future<Map<String, dynamic>> list() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.users), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> retrieve(int id) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.user(id)), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> me() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.usersMe), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> update(
      int id, Map<String, dynamic> body) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.put(
        Uri.parse(ApiUrls.user(id)),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> destroy(int id) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.delete(Uri.parse(ApiUrls.user(id)), headers: headers),
    );
    return _decode(res);
  }

  static Map<String, dynamic> _decode(http.Response res) {
    try {
      return jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      return {'error': 'Invalid response (${res.statusCode})'};
    }
  }
}
