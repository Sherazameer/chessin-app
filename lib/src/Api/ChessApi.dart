// lib/src/Api/ChessApi.dart
// (was chess_api_service.dart)
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../at_urls.dart';
import '../models/chess_models.dart';
import 'authentication.dart';

class ChessApi {
  final http.Client _client;

  ChessApi({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> fetchGameDetail(String gameId) async {
    final res = await AuthManager.authedRequest(
      (headers) =>
          _client.get(Uri.parse(ApiUrls.gameDetail(gameId)), headers: headers),
      json: false,
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to load game: ${res.statusCode}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  Future<BoardState> fetchBoardState(String gameId) async {
    final data = await fetchGameDetail(gameId);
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

  Future<Map<String, dynamic>> fetchStatus(String gameId) async {
    final res = await AuthManager.authedRequest(
      (headers) => _client.get(Uri.parse(ApiUrls.gameStatusFor(gameId)),
          headers: headers),
      json: false,
    );
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  void dispose() => _client.close();
}
