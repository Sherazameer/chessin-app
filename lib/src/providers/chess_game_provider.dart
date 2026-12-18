// lib/providers/chess_game_provider.dart
import 'dart:async';
import 'package:flutter/foundation.dart';

import '../models/chess_models.dart';
import '../Api/ChessApi.dart';
import '../Services/Time.dart';
import '../WebSocket/WebSocket.dart';

class ChessGameProvider extends ChangeNotifier {
  final ChessApi api;
  final Time timeService;
  final WebSocket ws;
  final String gameId;

  BoardState? currentBoardState;
  List<List<int>> possibleMoves = [];
  List<int>? selectedPiece;
  bool isLoading = false;
  String statusMessage = '';
  bool _initialized = false;

  StreamSubscription<Map<String, dynamic>>? _sub;
  Future<String?> Function()? onAskPromotion;

  ChessGameProvider({
    required this.ws,
    required this.gameId,
    ChessApi? apiService,
  })  : api = apiService ?? ChessApi(),
        timeService = Time() {
    timeService.onUpdate = (_, __) => notifyListeners();
    _sub = ws.messages.listen(_onWsMessage);
  }

  int get whiteTime => timeService.whiteTime;
  int get blackTime => timeService.blackTime;

  // ================================================================
  // INITIAL LOAD
  // ================================================================
  Future<void> initializeGame() async {
    if (_initialized) return;
    _initialized = true;

    try {
      // ✅ FIX: WS ko pehle ensure-connected karo, phir join bhejo
      await ws.ensureConnected();
      ws.joinGame(gameId);

      final board = await api.fetchBoardState(gameId);
      _renderBoard(board);
    } catch (e) {
      debugPrint('❌ initializeGame error: $e');
      statusMessage = 'Init error: $e';
      _initialized = false; // ✅ retry allow karo
      notifyListeners();
    }
  }

  // ================================================================
  // WS EVENTS — flat payload shape
  // ================================================================
  void _onWsMessage(Map<String, dynamic> msg) {
    final type = msg['type'] as String?;
    final payload = (msg['payload'] ?? {}) as Map<String, dynamic>;

    switch (type) {
      case 'game.move.result':
        _onMoveResult(payload);
        break;
      case 'game.resign.result':
        _onResignResult(payload);
        break;
      case 'error':
        statusMessage = payload['message']?.toString() ?? 'WS error';
        notifyListeners();
        break;
    }
  }

  void _onMoveResult(Map<String, dynamic> p) {
    isLoading = false;

    if (p['success'] != true) {
      statusMessage = p['error']?.toString() ?? 'Move failed';
      notifyListeners();
      return;
    }

    // ✅ FIX: support both flat and nested shapes
    Map? rawBoard;
    final bs = p['board_state'];
    if (bs is Map) {
      rawBoard = bs;
    } else if (p['data'] is Map && (p['data'] as Map)['board_state'] is Map) {
      rawBoard = (p['data'] as Map)['board_state'] as Map;
    }

    if (rawBoard != null) {
      _renderBoard(BoardState.fromJson(Map<String, dynamic>.from(rawBoard)));
    } else {
      debugPrint('⚠️ move.result missing board_state: $p');
      notifyListeners();
    }
  }

  void _onResignResult(Map<String, dynamic> p) {
    isLoading = false;
    timeService.stopTimeUpdate();
    statusMessage = 'Game over — opponent resigned';
    notifyListeners();
  }

  // ================================================================
  // RENDER
  // ================================================================
  void _renderBoard(BoardState boardState) {
    currentBoardState = boardState;
    _logClock(
      '[clock][game=$gameId][provider] board update '
      'currentPlayer=${boardState.currentPlayer} '
      'white=${boardState.timeState.whiteTime}s '
      'black=${boardState.timeState.blackTime}s '
      'backendActive=${boardState.timeState.activePlayer} '
      'gameOver=${boardState.gameOver}',
    );
    final gameOverState = boardState.gameOverState;
    if (boardState.gameOver == true && gameOverState != null) {
      switch (gameOverState.reason) {
        case 'timeout':
          statusMessage = 'Time out — ${gameOverState.winner ?? 'draw'} wins';
          break;
        case 'checkmate':
          statusMessage =
              'Checkmate — ${gameOverState.winner ?? 'opponent'} wins';
          break;
        default:
          statusMessage = 'Game over: ${gameOverState.reason}';
      }
    } else {
      statusMessage =
          'Current: ${boardState.currentPlayer}${boardState.inCheck ? " (Check!)" : ""}';
    }
    timeService.updateTimeDisplay(
      boardState.timeState,
      fallbackActivePlayer: boardState.currentPlayer,
    );
    if (boardState.gameOver == true) {
      _logClock(
        '[clock][game=$gameId][provider] game over; stopping local clock '
        'reason=${gameOverState?.reason}',
      );
      timeService.stopTimeUpdate();
    } else {
      _logClock(
          '[clock][game=$gameId][provider] active game; starting local clock');
      timeService.startTimeUpdate();
    }
    notifyListeners();
  }

  void _logClock(String message) {
    if (kDebugMode) debugPrint(message);
  }

  // ================================================================
  // SELECTION
  // ================================================================
  Future<void> handleSquareTap(int x, int frontendY) async {
    if (currentBoardState == null) return;

    // ✅ FIX: backend coords (render ke saath consistent)
    final backendY = 7 - frontendY;

    // Case 1: kuch selected hai
    if (selectedPiece != null) {
      final isPossible =
          possibleMoves.any((m) => m[0] == x && m[1] == backendY);

      if (isPossible) {
        // Valid move — bhejo
        await _handleMoveSelection(x, backendY);
        return;
      }

      // Same square pe dubara tap → deselect
      if (selectedPiece![0] == x && selectedPiece![1] == backendY) {
        _resetSelection();
        return;
      }

      // Naya piece select karo (agar own piece hai)
      final piece = currentBoardState!.board[backendY][x];
      if (piece != null && piece.isNotEmpty && _isPieceOfCurrentPlayer(piece)) {
        // ✅ FIX: seedha selectedPiece set karo, double-notify avoid karo
        selectedPiece = [x, backendY];
        possibleMoves = [];
        notifyListeners();
        _fetchPossibleMoves(x, backendY);
      } else {
        _resetSelection();
      }
      return;
    }

    // Case 2: kuch selected nahi — select karo
    _handlePieceSelection(x, backendY);
  }

  bool _isPieceOfCurrentPlayer(String? piece) {
    // ✅ FIX: empty string aur null dono reject karo
    if (piece == null || piece.isEmpty || currentBoardState == null) {
      return false;
    }
    return currentBoardState!.currentPlayer == 'white'
        ? piece == piece.toUpperCase()
        : piece == piece.toLowerCase();
  }

  void _handlePieceSelection(int x, int backendY) {
    final piece = currentBoardState!.board[backendY][x];

    // ✅ FIX: empty square pe selection mat karo
    if (piece == null || piece.isEmpty) return;

    if (_isPieceOfCurrentPlayer(piece)) {
      selectedPiece = [x, backendY];
      notifyListeners();
      _fetchPossibleMoves(x, backendY);
    }
  }

  Future<void> _fetchPossibleMoves(int x, int y) async {
    isLoading = true;
    notifyListeners();
    try {
      final data = await api.fetchPossibleMoves(gameId, x, y);
      final raw = data['possible_moves'];
      if (raw is! List) {
        possibleMoves = [];
      } else {
        // ✅ FIX: safe parse — har move [x, y] ya {x, y} shape handle
        possibleMoves = raw
            .map<List<int>>((m) {
              if (m is List && m.length >= 2) {
                return [(m[0] as num).toInt(), (m[1] as num).toInt()];
              }
              if (m is Map && m['x'] != null && m['y'] != null) {
                return [(m['x'] as num).toInt(), (m['y'] as num).toInt()];
              }
              return <int>[];
            })
            .where((m) => m.length == 2)
            .toList();
      }
    } catch (e) {
      // ✅ FIX: log karo, silently mat nigalo
      debugPrint('❌ fetchPossibleMoves error: $e');
      possibleMoves = [];
      statusMessage = 'Moves error';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _handleMoveSelection(int x, int backendY) async {
    if (selectedPiece == null || currentBoardState == null) return;

    final sX = selectedPiece![0];
    final sY = selectedPiece![1];
    final piece = currentBoardState!.board[sY][sX];

    // Same square → deselect
    if (sX == x && sY == backendY) {
      _resetSelection();
      return;
    }

    // ✅ FIX: piece null/empty guard
    if (piece == null || piece.isEmpty) {
      _resetSelection();
      return;
    }

    // Pawn promotion?
    final isPawn = piece.toLowerCase() == 'p';
    final isPromotion = isPawn &&
        ((piece == 'P' && backendY == 0) || (piece == 'p' && backendY == 7));

    String? promo;
    if (isPromotion) {
      promo = await _askPromotion();
      if (promo == null) {
        _resetSelection();
        return;
      }
    }

    // ✅ FIX: selection clear + loading set ek hi notify mein
    selectedPiece = null;
    possibleMoves = [];
    isLoading = true;
    notifyListeners();

    ws.makeMove(gameId, sX, sY, x, backendY, promotion: promo);
    // ⚠️ isLoading = false sirf WS response aane par (_onMoveResult mein)
    // Timeout ke liye 5s baad force-reset:
    Future.delayed(const Duration(seconds: 5), () {
      if (isLoading) {
        isLoading = false;
        notifyListeners();
      }
    });
  }

  Future<String?> _askPromotion() async {
    if (onAskPromotion != null) return await onAskPromotion!();
    return 'q';
  }

  // ================================================================
  // ACTIONS
  // ================================================================
  Future<void> handleResign() async {
    isLoading = true;
    notifyListeners();
    ws.resignGame(gameId);
  }

  Future<void> startNewGame() async {
    isLoading = true;
    notifyListeners();
    try {
      final data = await api.newGame();
      if (data['success'] == true && data['board_state'] != null) {
        _resetSelection();
        _renderBoard(BoardState.fromJson(
            Map<String, dynamic>.from(data['board_state'])));
      }
    } catch (_) {
      statusMessage = 'New game failed';
    }
    isLoading = false;
    notifyListeners();
  }

  void _resetSelection() {
    selectedPiece = null;
    possibleMoves = [];
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    timeService.dispose();
    api.dispose();
    super.dispose();
  }
}
