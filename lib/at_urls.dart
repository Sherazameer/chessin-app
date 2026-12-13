// lib/at_urls.dart
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiUrls {
  static String get baseUrl {
    if (kIsWeb) return 'http://localhost:8000';
    if (Platform.isAndroid) return 'http://10.0.2.2:8000'; // emulator
    return 'http://localhost:8000'; // iOS sim / desktop
    // Real device ke liye: 'http://<your-lan-ip>:8000'
  }

  // ---- Auth ----
  static final String login = '$baseUrl/api/auth/login/';
  static final String register = '$baseUrl/api/auth/register/';
  static final String logout = '$baseUrl/api/auth/logout/';
  static final String refresh = '$baseUrl/api/auth/refresh/';

  // ---- Users ----
  static final String users = '$baseUrl/api/auth/users/';
  static final String usersMe = '$baseUrl/api/auth/users/me/';
  static String user(int id) => '$baseUrl/api/auth/users/$id/';

  // ---- Accounts ----
  static final String accounts = '$baseUrl/api/auth/accounts/';
  static final String accountsMy = '$baseUrl/api/auth/accounts/my_account/';
  static String account(int id) => '$baseUrl/api/auth/accounts/$id/';

  // ---- Time ----
  static final String time = '$baseUrl/api/time/';
  static final String selectTime = '$baseUrl/api/time/select/';
  static final String clearTime = '$baseUrl/api/time/clear/';

  // ---- Lobby ----
  static final String lobby = '$baseUrl/api/lobby/';
  static final String findOpponent = '$baseUrl/api/lobby/find-opponent/';
  static final String gameStatus = '$baseUrl/api/lobby/game-status/';
  static final String activeUsers = '$baseUrl/api/lobby/active-users/';

  // ---- Chess ----
  static String gameDetail(String id) => '$baseUrl/api/chess/games/$id/';
  static String possibleMoves(String id) =>
      '$baseUrl/api/chess/games/$id/possible-moves/';
  static String gameStatusFor(String id) =>
      '$baseUrl/api/chess/games/$id/status/';
  static String resign(String id) => '$baseUrl/api/chess/games/$id/resign/';
  static final String newGame = '$baseUrl/api/chess/new-game/';

  // ---- WebSocket ----
  static String wsChess(String token) {
    final ws = baseUrl.replaceFirst('http', 'ws');
    return '$ws/ws/chess/?token=$token';
  }
}
