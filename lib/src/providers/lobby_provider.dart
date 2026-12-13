// lib/providers/lobby_provider.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import '../WebSocket/WebSocket.dart';
import '../Api/TimeApi.dart';

enum LobbyState { idle, selectingTime, waiting, matched, error }

class LobbyProvider extends ChangeNotifier {
  final WebSocket ws;

  LobbyState state = LobbyState.idle;
  String? selectedTimeControl;
  String? waitingGameId;
  String? activeGameId;
  String? opponentUsername;
  String? myColor;
  String? errorMessage;

  StreamSubscription<Map<String, dynamic>>? _sub;

  LobbyProvider({required this.ws}) {
    _sub = ws.messages.listen(_onMessage);
  }

  // ================================================================
  // TIME CONTROL
  // ================================================================
  Future<void> selectTimeControl(String tc) async {
    state = LobbyState.selectingTime;
    errorMessage = null;
    notifyListeners();

    final res = await TimeApi.select(tc);
    if (res['_status'] == 200 && res['success'] == true) {
      selectedTimeControl = tc;
      state = LobbyState.idle;
    } else {
      errorMessage = res['error']?.toString() ?? 'Failed to set time control';
      state = LobbyState.error;
    }
    notifyListeners();
  }

  // ================================================================
  // MATCHMAKING
  // ================================================================
  void findOpponent() {
    if (selectedTimeControl == null) {
      errorMessage = 'Select a time control first';
      notifyListeners();
      return;
    }
    state = LobbyState.waiting;
    errorMessage = null;
    notifyListeners();
    unawaited(_sendFindOpponent(selectedTimeControl!));
  }

  Future<void> _sendFindOpponent(String timeControl) async {
    if (!await ws.ensureConnected()) {
      if (state != LobbyState.waiting) return;
      errorMessage = 'Could not connect to matchmaking. Please try again.';
      state = LobbyState.error;
      notifyListeners();
      return;
    }
    if (state == LobbyState.waiting) ws.findOpponent(timeControl);
  }

  void cancelSearch() {
    if (state == LobbyState.waiting) {
      state = LobbyState.idle;
      notifyListeners();
    }
  }

  // ================================================================
  // WS HANDLERS
  // ================================================================
  void _onMessage(Map<String, dynamic> msg) {
    final type = msg['type'] as String?;
    final payload = (msg['payload'] ?? {}) as Map<String, dynamic>;

    switch (type) {
      case 'lobby.find_opponent.result':
        _onFindOpponentResult(payload);
        break;
      case 'lobby.opponent_matched':
        _onOpponentMatched(payload);
        break;
      case 'game.joined':
        _onGameJoined(payload);
        break;
      case 'error':
        errorMessage = payload['message']?.toString() ?? 'Error';
        notifyListeners();
        break;
    }
  }

  void _onFindOpponentResult(Map<String, dynamic> p) {
    if (p['matched'] == true) {
      activeGameId = p['game_id'] as String?;
      opponentUsername = p['opponent'] as String?;
      myColor = p['player_color'] as String?;
      state = LobbyState.matched;
      if (activeGameId != null) ws.joinGame(activeGameId!);
    } else if (p['waiting'] == true) {
      waitingGameId = p['game_id'] as String?;
      myColor = p['player_color'] as String?;
      state = LobbyState.waiting;
    }
    notifyListeners();
  }

  void _onOpponentMatched(Map<String, dynamic> p) {
    activeGameId = p['game_id'] as String?;
    opponentUsername = p['opponent'] as String?;
    myColor = p['player_color'] as String?;
    state = LobbyState.matched;
    if (activeGameId != null) ws.joinGame(activeGameId!);
    notifyListeners();
  }

  void _onGameJoined(Map<String, dynamic> p) {
    activeGameId = p['game_id'] as String?;
    notifyListeners();
  }

  // ================================================================
  void reset() {
    state = LobbyState.idle;
    waitingGameId = null;
    activeGameId = null;
    opponentUsername = null;
    myColor = null;
    errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
