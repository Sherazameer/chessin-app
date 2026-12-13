import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../at_urls.dart';

class AuthManager {
  static const _kAccess = 'access_token';
  static const _kRefresh = 'refresh_token';
  static const _kUserId = 'user_id';
  static const _kUsername = 'username';

  static String? _accessToken;
  static String? _refreshToken;
  static int? _userId;
  static String? _username;
  static Future<bool>? _refreshInFlight;

  static bool get isAuthenticated => _accessToken != null;
  static String? get accessToken => _accessToken;
  static int? get userId => _userId;
  static String? get username => _username;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString(_kAccess);
    _refreshToken = prefs.getString(_kRefresh);
    _userId = prefs.getInt(_kUserId);
    _username = prefs.getString(_kUsername);
  }

  static Future<void> saveSession(Map<String, dynamic> data) async {
    _accessToken = data['access'] as String?;
    _refreshToken = data['refresh'] as String?;
    _userId = data['user_id'] as int?;
    _username = data['username'] as String?;

    final prefs = await SharedPreferences.getInstance();
    if (_accessToken != null) await prefs.setString(_kAccess, _accessToken!);
    if (_refreshToken != null) await prefs.setString(_kRefresh, _refreshToken!);
    if (_userId != null) await prefs.setInt(_kUserId, _userId!);
    if (_username != null) await prefs.setString(_kUsername, _username!);
  }

  static Future<void> clearSession() async {
    _accessToken = _refreshToken = _username = null;
    _userId = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kAccess);
    await prefs.remove(_kRefresh);
    await prefs.remove(_kUserId);
    await prefs.remove(_kUsername);
  }

  /// Har request ke saath jaane wale headers (DualAuthentication ke JWT branch jaisa)
  static Map<String, String> headers({bool json = true}) {
    final h = <String, String>{};
    if (json) h['Content-Type'] = 'application/json';
    if (_accessToken != null) h['Authorization'] = 'Bearer $_accessToken';
    return h;
  }

  /// Sends an authenticated request and retries it once after refreshing on 401.
  static Future<http.Response> authedRequest(
    Future<http.Response> Function(Map<String, String> headers) request, {
    bool json = true,
  }) async {
    final response = await request(headers(json: json));
    if (response.statusCode != 401) return response;

    if (!await tryRefresh()) return response;
    return request(headers(json: json));
  }

  /// Access token expire ho jaye to refresh karke retry karo
  static Future<bool> tryRefresh() {
    return _refreshInFlight ??= _performRefresh().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  static Future<bool> _performRefresh() async {
    if (_refreshToken == null) return false;
    try {
      final res = await http.post(
        Uri.parse(ApiUrls.refresh),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh': _refreshToken}),
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final access = data['access'];
        if (access is! String || access.isEmpty) return false;
        _accessToken = access;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_kAccess, access);
        return true;
      }
    } catch (_) {}
    return false;
  }
}
