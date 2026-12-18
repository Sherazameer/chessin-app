class MoveData {
  final int startX;
  final int startY;
  final int endX;
  final int endY;
  final String? promotion;

  MoveData({
    required this.startX,
    required this.startY,
    required this.endX,
    required this.endY,
    this.promotion,
  });

  Map<String, dynamic> toJson() => {
        'startX': startX,
        'startY': startY,
        'endX': endX,
        'endY': endY,
        if (promotion != null) 'promotion': promotion,
      };
}

class MoveHistoryEntry {
  final MoveData move;
  final List<List<String?>> board;

  MoveHistoryEntry({required this.move, required this.board});

  factory MoveHistoryEntry.fromJson(Map<String, dynamic> json) {
    return MoveHistoryEntry(
      move: MoveData(
        startX: json['move']['startX'],
        startY: json['move']['startY'],
        endX: json['move']['endX'],
        endY: json['move']['endY'],
      ),
      board: (json['board'] as List)
          .map((row) => (row as List).map((e) => e as String?).toList())
          .toList(),
    );
  }
}

class TimeState {
  final int whiteTime;
  final int blackTime;
  final String? activePlayer;

  TimeState({
    required this.whiteTime,
    required this.blackTime,
    this.activePlayer,
  });

  factory TimeState.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return TimeState(whiteTime: 0, blackTime: 0);
    }

    // New nested shape: { white: {time_remaining, is_active}, black: {...} }
    final white = json['white'];
    final black = json['black'];

    if (white is Map || black is Map) {
      final wRem = _toSeconds(white?['time_remaining']);
      final bRem = _toSeconds(black?['time_remaining']);

      String? active;
      if (white?['is_active'] == true) active = 'white';
      if (black?['is_active'] == true) active = 'black';

      return TimeState(
        whiteTime: wRem,
        blackTime: bRem,
        activePlayer: active,
      );
    }

    // Legacy flat shape fallback (white_time, black_time, active_player)
    return TimeState(
      whiteTime: _toSeconds(json['white_time']),
      blackTime: _toSeconds(json['black_time']),
      activePlayer: json['active_player']?.toString(),
    );
  }

  static int _toSeconds(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    if (v is double) return v.round();
    if (v is String) return double.tryParse(v)?.round() ?? 0;
    return 0;
  }
}

class GameOverState {
  final String reason;
  final String? winner;

  GameOverState({required this.reason, this.winner});

  factory GameOverState.fromJson(Map<String, dynamic> json) {
    return GameOverState(
      reason: json['reason'] ?? '',
      winner: json['winner'],
    );
  }
}

class BoardState {
  final List<List<String?>> board;
  final Map<String, String> pieceSymbols;
  final String currentPlayer;
  final bool inCheck;
  final bool? gameOver;
  final GameOverState? gameOverState;
  final TimeState timeState;
  final List<MoveHistoryEntry> moveHistory;
  final bool canUndo;
  final bool canRedo;
  final dynamic drawOffer;

  BoardState({
    required this.board,
    required this.pieceSymbols,
    required this.currentPlayer,
    required this.inCheck,
    this.gameOver,
    this.gameOverState,
    required this.timeState,
    this.moveHistory = const [],
    this.canUndo = false,
    this.canRedo = false,
    this.drawOffer,
  });

  factory BoardState.fromJson(Map<String, dynamic> json) {
    final boardRaw = json['board'] as List;
    final board = boardRaw
        .map((row) => (row as List).map((e) => e as String?).toList())
        .toList();

    final symbols = <String, String>{};
    if (json['piece_symbols'] != null) {
      (json['piece_symbols'] as Map).forEach((k, v) {
        symbols[k.toString()] = v.toString();
      });
    }

    final gameOverJson = json['game_over'];
    GameOverState? gos;
    bool? gameOverBool;
    if (gameOverJson is bool) {
      gameOverBool = gameOverJson;
      final gosJson = json['game_over_state'];
      if (gameOverBool == true && gosJson is Map) {
        gos = GameOverState.fromJson(Map<String, dynamic>.from(gosJson));
      }
    } else if (gameOverJson is Map) {
      final innerBool = gameOverJson['game_over'];
      gameOverBool = innerBool == true;
      if (gameOverBool == true) {
        gos = GameOverState.fromJson(Map<String, dynamic>.from(gameOverJson));
      }
    }

    final historyRaw = json['move_history'] as List? ?? [];
    final history = historyRaw
        .where((e) => e is Map && e['move'] != null)
        .map((e) => MoveHistoryEntry.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    return BoardState(
      board: board,
      pieceSymbols: symbols,
      currentPlayer: json['current_player']?.toString() ?? 'white',
      inCheck: json['in_check'] == true,
      gameOver: gameOverBool,
      gameOverState: gos,
      timeState: TimeState.fromJson(
        json['time_state'] != null
            ? Map<String, dynamic>.from(json['time_state'])
            : null,
      ),
      moveHistory: history,
      canUndo: json['can_undo'] == true || json['canUndo'] == true,
      canRedo: json['can_redo'] == true || json['canRedo'] == true,
      drawOffer: json['draw_offer'],
    );
  }

  BoardState copyWith({
    List<List<String?>>? board,
    String? currentPlayer,
    bool? inCheck,
    bool? gameOver,
    GameOverState? gameOverState,
    TimeState? timeState,
    List<MoveHistoryEntry>? moveHistory,
    bool? canUndo,
    bool? canRedo,
  }) {
    return BoardState(
      board: board ?? this.board,
      pieceSymbols: pieceSymbols,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      inCheck: inCheck ?? this.inCheck,
      gameOver: gameOver ?? this.gameOver,
      gameOverState: gameOverState ?? this.gameOverState,
      timeState: timeState ?? this.timeState,
      moveHistory: moveHistory ?? this.moveHistory,
      canUndo: canUndo ?? this.canUndo,
      canRedo: canRedo ?? this.canRedo,
      drawOffer: drawOffer,
    );
  }
}
