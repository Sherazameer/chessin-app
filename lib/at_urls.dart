// lib/at_urls.dart
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiUrls {
  static String get baseUrl {
    if (kIsWeb) return 'http://localhost:8000';
    if (Platform.isAndroid) return 'http://10.0.2.2:8000'; // emulator
    return 'http://localhost:8000';                       // iOS sim / desktop
    // Real device ke liye: 'http://<your-lan-ip>:8000'
  }

  static String get login    => '$baseUrl/api/auth/login/';
  static String get register => '$baseUrl/api/auth/register/';
  static String get logout   => '$baseUrl/api/auth/logout/';
  static String get refresh  => '$baseUrl/api/auth/refresh/';

  static String get users    => '$baseUrl/api/auth/users/';
  static String get usersMe  => '$baseUrl/api/auth/users/me/';
  static String user(int id) => '$baseUrl/api/auth/users/$id/';

  static String get accounts   => '$baseUrl/api/auth/accounts/';
  static String get accountsMy => '$baseUrl/api/auth/accounts/my_account/';
  static String account(int id) => '$baseUrl/api/auth/accounts/$id/';
}