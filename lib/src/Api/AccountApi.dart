// lib/src/Api/AccountApi.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart'; // ✅ Sahi relative path
import '../Api/authentication.dart';

class AccountApi {
  static Future<Map<String, dynamic>> list() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.accounts), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> myAccount() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.accountsMy), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> retrieve(int id) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.account(id)), headers: headers),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> create(Map<String, dynamic> body) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.post(
        Uri.parse(ApiUrls.accounts),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> update(
      int id, Map<String, dynamic> body) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.put(
        Uri.parse(ApiUrls.account(id)),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> partialUpdate(
      int id, Map<String, dynamic> body) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.patch(
        Uri.parse(ApiUrls.account(id)),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> destroy(int id) async {
    final res = await AuthManager.authedRequest(
      (headers) =>
          http.delete(Uri.parse(ApiUrls.account(id)), headers: headers),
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
