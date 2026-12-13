import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/providers/chess_game_provider.dart';
import 'package:chess_app/src/WebSocket/WebSocket.dart';

class GameBoardPage extends StatelessWidget {
  final String gameId;
  const GameBoardPage({super.key, required this.gameId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ChessGameProvider(
        ws: ctx.read<WebSocket>(),
        gameId: gameId,
      )..initializeGame(),
      child: const _GameBoardView(),
    );
  }
}

class _GameBoardView extends StatefulWidget {
  const _GameBoardView();

  @override
  State<_GameBoardView> createState() => _GameBoardViewState();
}

class _GameBoardViewState extends State<_GameBoardView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final game = context.read<ChessGameProvider>();
      game.onAskPromotion = () => showDialog<String>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              title: const Text('Promote Pawn'),
              content: Wrap(
                spacing: 8,
                children: ['q', 'r', 'b', 'n']
                    .map((piece) => ChoiceChip(
                          selected: false,
                          label: Text(piece.toUpperCase()),
                          onSelected: (_) =>
                              Navigator.pop(dialogContext, piece),
                        ))
                    .toList(),
              ),
            ),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ChessGameProvider>(
      builder: (context, game, _) {
        final board = game.currentBoardState?.board;
        if (board == null) {
          return const Scaffold(
            backgroundColor: Color(0xFF06130E),
            body: Center(
                child: CircularProgressIndicator(color: Color(0xFFE5C76B))),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFF06130E),
          body: SafeArea(
            child: Column(
              children: [
                // Opponent time + name
                _playerBar('Opponent', game.blackTime, false),
                const SizedBox(height: 8),

                // Board
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color(0xFFE5C76B), width: 4),
                        ),
                        child: _buildBoard(context, game, board),
                      ),
                    ),
                  ),
                ),

                // My time + name
                _playerBar('You', game.whiteTime, true),
                const SizedBox(height: 8),

                // Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: game.handleResign,
                      icon: const Icon(Icons.flag),
                      label: const Text('Resign'),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBoard(
      BuildContext context, ChessGameProvider game, List<List<String?>> board) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        // ✅ FIX: board ka actual size LayoutBuilder se lo, context se nahi
        final cellW = constraints.maxWidth / 8;
        final cellH = constraints.maxHeight / 8;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) {
            final local = details.localPosition;
            final x = (local.dx / cellW).floor().clamp(0, 7);
            final y = (local.dy / cellH).floor().clamp(0, 7);
            game.handleSquareTap(x, y);
          },
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 64,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8,
            ),
            itemBuilder: (context, index) {
              final x = index % 8;
              final y = index ~/ 8; // y = 0 top … 7 bottom

              // ✅ FIX: orientation — white BOTTOM (standard chess)
              final backendY = 7 - y;
              final piece = board[backendY][x];

              final isLight = (x + y) % 2 == 0;
              final isSelected = game.selectedPiece != null &&
                  game.selectedPiece![0] == x &&
                  game.selectedPiece![1] == backendY;
              final isPossible =
                  game.possibleMoves.any((m) => m[0] == x && m[1] == backendY);

              return Container(
                color: isSelected
                    ? Colors.amber
                    : isPossible
                        ? Colors.green.withOpacity(0.5)
                        : isLight
                            ? const Color(0xFFEADFC8)
                            : const Color(0xFF6B8A76),
                child: Center(
                  child: Text(
                    _symbol(piece),
                    style: const TextStyle(fontSize: 34),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _symbol(String? piece) {
    // ✅ FIX: null/empty guard
    if (piece == null || piece.isEmpty) return '';
    const map = {
      'K': '♔',
      'Q': '♕',
      'R': '♖',
      'B': '♗',
      'N': '♘',
      'P': '♙',
      'k': '♚',
      'q': '♛',
      'r': '♜',
      'b': '♝',
      'n': '♞',
      'p': '♟',
    };
    return map[piece] ?? '';
  }

  Widget _playerBar(String name, int seconds, bool isMe) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1711),
        borderRadius: BorderRadius.circular(10),
        border:
            Border.all(color: isMe ? const Color(0xFFE5C76B) : Colors.white12),
      ),
      child: Row(
        children: [
          const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white)),
          const SizedBox(width: 10),
          Text(name, style: const TextStyle(color: Colors.white)),
          const Spacer(),
          Text('$m:$s',
              style: const TextStyle(
                  color: Color(0xFFE5C76B),
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
