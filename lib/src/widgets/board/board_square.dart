import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/game_color.dart';
import 'chess_piece.dart';

class BoardSquare extends StatelessWidget {
  final int x;
  final int y;
  final String? piece;
  final double pieceSize; // <-- new
  final bool isLight;
  final bool isSelected;
  final bool isPossible;
  final bool isLastMove;
  final bool isCheck;
  final String? coordRank;
  final String? coordFile;

  const BoardSquare({
    super.key,
    required this.x,
    required this.y,
    required this.piece,
    required this.pieceSize, // <-- required
    required this.isLight,
    required this.isSelected,
    required this.isPossible,
    required this.isLastMove,
    required this.isCheck,
    this.coordRank,
    this.coordFile,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    if (isSelected) {
      bg = BoardColors.selected;
    } else if (isPossible) {
      bg = Color.lerp(
        isLight ? BoardColors.light : BoardColors.dark,
        BoardColors.possible,
        0.55,
      )!;
    } else if (isCheck) {
      bg = BoardColors.check.withOpacity(0.65);
    } else if (isLastMove) {
      bg = Color.lerp(
        isLight ? BoardColors.light : BoardColors.dark,
        BoardColors.lastMove,
        0.35,
      )!;
    } else {
      bg = isLight ? BoardColors.light : BoardColors.dark;
    }

    final coordColor = isLight
        ? Colors.white.withOpacity(0.75)
        : Colors.white.withOpacity(0.65);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      color: bg,
      child: Stack(
        children: [
          if (coordRank != null)
            Positioned(
              top: 2,
              left: 3,
              child: Text(
                coordRank!,
                style: TextStyle(
                  color: coordColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          if (coordFile != null)
            Positioned(
              bottom: 2,
              right: 3,
              child: Text(
                coordFile!,
                style: TextStyle(
                  color: coordColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          Center(
            child: piece != null && piece!.isNotEmpty
                ? ChessPiece(piece: piece!, size: pieceSize) // <-- pass size
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
