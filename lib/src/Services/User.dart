// lib/src/Services/User.dart
class User {
  // ── Validation ───────────────────────────────────────────
  static String? validateRequiredFields(
      Map<String, dynamic> data, List<String> required) {
    for (final f in required) {
      if (data[f] == null ||
          (data[f] is String && (data[f] as String).trim().isEmpty)) {
        return 'Missing required field: $f';
      }
    }
    return null;
  }

  static String? validatePasswordStrength(String? password) {
    if (password == null || password.isEmpty) return 'Password is required';
    if (password.length < 8)
      return 'Password must be at least 8 characters long';
    return null;
  }

  static String? validatePasswordsMatch(String password, String? confirm) {
    if (confirm != null && confirm != password) return 'Passwords do not match';
    return null;
  }

  // ── Actor tag (backend ka actor_tag() mirror) ────────────
  static ({String tag, String message}) actorTag(
      {String? username, bool isAdmin = false}) {
    if (username == null)
      return (tag: 'anonymous', message: 'Anonymous request');
    if (isAdmin)
      return (tag: 'is_admin', message: 'API accessed by is_admin ($username)');
    return (tag: 'user', message: 'API accessed by user ($username)');
  }

  // ── User serialize (get_user_data mirror) ────────────────
  static Map<String, dynamic> getUserData(Map<String, dynamic> user) => {
        'id': user['id'],
        'username': user['username'],
        'first_name': user['first_name'] ?? '',
        'last_name': user['last_name'] ?? '',
        'email': user['email'] ?? '',
        'is_active': user['is_active'] ?? true,
        'date_joined': user['date_joined'],
      };
}
