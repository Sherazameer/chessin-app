// lib/providers/auth_provider.dart
import 'package:flutter/foundation.dart';
import '../Api/AuthApi.dart';
import '../Api/authentication.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  bool get isAuthenticated => AuthManager.isAuthenticated;
  String? get username => AuthManager.username;

  // ----------------------------------------------------------------
  // LOGIN
  // ----------------------------------------------------------------
  Future<bool> login(String username, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final data = await AuthApi.login(username, password);
    final status = data['_status'] as int? ?? 0;

    isLoading = false;
    if (status == 200 && AuthManager.isAuthenticated) {
      notifyListeners();
      return true;
    }
    errorMessage = data['error']?.toString() ??
        data['detail']?.toString() ??
        'Login failed';
    notifyListeners();
    return false;
  }

  // ----------------------------------------------------------------
  // REGISTER
  // ----------------------------------------------------------------
  Future<bool> register(
      String username, String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final data = await AuthApi.register(username, email, password);
    final status = data['_status'] as int? ?? 0;

    isLoading = false;
    if (status == 201) {
      notifyListeners();
      return true;
    }
    errorMessage = data['error']?.toString() ??
        data['detail']?.toString() ??
        'Registration failed';
    notifyListeners();
    return false;
  }

  // ----------------------------------------------------------------
  // LOGOUT
  // ----------------------------------------------------------------
  Future<void> logout() async {
    await AuthApi.logout();
    notifyListeners();
  }
}