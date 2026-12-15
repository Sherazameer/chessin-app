import 'package:flutter/material.dart';
import 'board_square.dart';

class ChessBoard extends StatelessWidget {
  final List<List<String?>> board;
  final int? selectedX;
  final int? selectedY;
  final List<List<int>> possibleMoves;
  final void Function(int x, int frontendY) onSquareTap;

  const ChessBoard({
    super.key,
    required this.board,
    this.selectedX,
    this.selectedY,
    required this.possibleMoves,
    required this.onSquareTap,
  });

  static const _files = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h'];
  static const _ranks = ['8', '7', '6', '5', '4', '3', '2', '1'];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final cellW = constraints.maxWidth / 8;
        final cellH = constraints.maxHeight / 8;
        // Piece size = ~78% of square (professional chess look)
        final pieceSize = cellW * 0.75;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) {
            final local = details.localPosition;
            final x = (local.dx / cellW).floor().clamp(0, 7);
            final y = (local.dy / cellH).floor().clamp(0, 7);
            onSquareTap(x, y);
          },
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 64,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8,
            ),
            itemBuilder: (context, index) {
              final x = index % 8;
              final y = index ~/ 8;
              final backendY = 7 - y;
              final piece = board[backendY][x];
              final isLight = (x + y) % 2 == 0;
              final isSelected = selectedX == x && selectedY == backendY;
              final isPossible =
                  possibleMoves.any((m) => m[0] == x && m[1] == backendY);

              return BoardSquare(
                x: x,
                y: y,
                piece: piece,
                pieceSize: pieceSize, // <-- pass size
                isLight: isLight,
                isSelected: isSelected,
                isPossible: isPossible,
                isLastMove: false,
                isCheck: false,
                coordRank: x == 0 ? _ranks[y] : null,
                coordFile: y == 7 ? _files[x] : null,
              );
            },
          ),
        );
      },
    );
  }
}
