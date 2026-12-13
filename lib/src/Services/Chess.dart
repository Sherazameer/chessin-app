// lib/src/Services/Chess.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart';
import '../models/chess_models.dart';
import '../Api/authentication.dart';

class Chess {
  final http.Client _client;

  Chess({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch full game detail (replaces old `fetchInitialBoard`)
  Future<BoardState> fetchGameDetail(String gameId) async {
    final res = await AuthManager.authedRequest(
      (headers) =>
          _client.get(Uri.parse(ApiUrls.gameDetail(gameId)), headers: headers),
      json: false,
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to load game: ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return BoardState.fromJson(
      Map<String, dynamic>.from(data['board_state']),
    );
  }

  Future<Map<String, dynamic>> fetchPossibleMoves(
      String gameId, int x, int y) async {
    final res = await AuthManager.authedRequest(
      (headers) => _client.get(
        Uri.parse('${ApiUrls.possibleMoves(gameId)}?x=$x&y=$y'),
        headers: {'Accept': 'application/json', ...headers},
      ),
      json: false,
    );
    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> newGame() async {
    final res = await AuthManager.authedRequest(
      (headers) => _client.post(Uri.parse(ApiUrls.newGame), headers: headers),
    );
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  void dispose() => _client.close();
}
