// lib/Services/Account.dart
class Account {
  static String? validateAccountFields(
      Map<String, dynamic> data, List<String> required) {
    for (final f in required) {
      if (!data.containsKey(f) ||
          data[f] == null ||
          data[f].toString().isEmpty) {
        return 'Missing required field: $f';
      }
    }
    return null;
  }

  static ({String tag, String message}) actorTag(
      {String? username, bool isAdmin = false}) {
    if (username == null)
      return (tag: 'anonymous', message: 'Anonymous request');
    if (isAdmin)
      return (tag: 'is_admin', message: 'API accessed by is_admin ($username)');
    return (tag: 'user', message: 'API accessed by user ($username)');
  }

  static Map<String, dynamic> getAccountData(Map<String, dynamic> account) => {
        'id': account['id'],
        'user_id': account['user_id'],
        'username': account['username'],
        'phone': account['phone'] ?? '',
        'address': account['address'] ?? '',
        'post': account['post'] ?? '',
        'date_joined': account['date_joined'],
      };
}
