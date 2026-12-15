import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/providers/chess_game_provider.dart';
import 'package:chess_app/src/WebSocket/WebSocket.dart';
import 'package:chess_app/src/widgets/board/chess_board.dart';
import 'package:chess_app/src/widgets/board/player_bar.dart';
import 'package:chess_app/src/widgets/board/board_action_button.dart';
import 'package:chess_app/src/widgets/board/move_history_bar.dart';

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
              backgroundColor: AppTheme.lightBlue,
              title: const Text('Promote Pawn',
                  style: TextStyle(color: AppTheme.primaryBlue)),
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
            backgroundColor: AppTheme.bgBottom,
            body: Center(
                child: CircularProgressIndicator(color: AppTheme.primaryBlue)),
          );
        }

        final isWhiteTurn = game.currentBoardState?.currentPlayer == 'white';

        return Scaffold(
          backgroundColor: AppTheme.bgBottom,
          body: AppTheme.background(
            child: SafeArea(
              child: Column(
                children: [
                  // Top Player Bar (Opponent)

                  PlayerBar(
                    name: 'Magnus',
                    rating: 2150,
                    seconds: game.blackTime,
                    isMe: false,
                    isActiveTurn: !isWhiteTurn,
                    statusText: isWhiteTurn
                        ? 'Your turn • Move as White'
                        : 'Opponent turn • Move as Black',
                  ),
                  // Move History Bar
                  const MoveHistoryBar(),
                  const SizedBox(height: 6),

                  // Board with frame/glow
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.95),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.55),
                                  blurRadius: 16,
                                  spreadRadius: 1,
                                ),
                                BoxShadow(
                                  color: AppTheme.primaryBlue.withOpacity(0.28),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: ChessBoard(
                              board: board,
                              selectedX: game.selectedPiece?[0],
                              selectedY: game.selectedPiece?[1],
                              possibleMoves: game.possibleMoves,
                              onSquareTap: game.handleSquareTap,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Move History Bar
                  const MoveHistoryBar(),

                  // Bottom Player Bar (You)
                  PlayerBar(
                    name: 'Alex (You)',
                    rating: 1842,
                    seconds: game.whiteTime,
                    isMe: true,
                    isActiveTurn: isWhiteTurn,
                    statusText: isWhiteTurn
                        ? 'Your turn • Move as White'
                        : 'Opponent turn • Move as Black',
                  ),
                  const SizedBox(height: 8),

                  // Action Buttons Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        BoardActionButton(
                          icon: Icons.flag,
                          label: 'Resign',
                          onTap: game.handleResign,
                        ),
                        BoardActionButton(
                          icon: Icons.handshake,
                          label: 'Draw Offer',
                          onTap: () {},
                        ),
                        BoardActionButton(
                          icon: Icons.undo,
                          label: 'Undo',
                          onTap: () {},
                        ),
                        BoardActionButton(
                          icon: Icons.redo,
                          label: 'Redo',
                          onTap: () {},
                        ),
                        BoardActionButton(
                          icon: Icons.chat_bubble_outline,
                          label: 'Chat',
                          onTap: () {},
                        ),
                        BoardActionButton(
                          icon: Icons.settings,
                          label: 'Settings',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
