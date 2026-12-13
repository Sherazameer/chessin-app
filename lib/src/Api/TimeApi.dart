// lib/src/Api/TimeApi.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart'; // ✅ Sahi relative path
import 'authentication.dart';

class TimeApi {
  static Future<Map<String, dynamic>> get() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.get(Uri.parse(ApiUrls.time), headers: headers),
      json: false,
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> select(String timeControl) async {
    final res = await AuthManager.authedRequest(
      (headers) => http.post(
        Uri.parse(ApiUrls.selectTime),
        headers: headers,
        body: jsonEncode({'time_control': timeControl}),
      ),
    );
    return _decode(res);
  }

  static Future<Map<String, dynamic>> clear() async {
    final res = await AuthManager.authedRequest(
      (headers) => http.delete(Uri.parse(ApiUrls.clearTime), headers: headers),
      json: false,
    );
    return _decode(res);
  }

  static Map<String, dynamic> _decode(http.Response res) {
    try {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      return {...data, '_status': res.statusCode};
    } catch (_) {
      return {
        'error': 'Invalid response (${res.statusCode})',
        '_status': res.statusCode,
      };
    }
  }
}
