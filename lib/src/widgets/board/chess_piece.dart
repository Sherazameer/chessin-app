import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/game_color.dart';

class ChessPiece extends StatelessWidget {
  final String piece;
  final double size;

  const ChessPiece({super.key, required this.piece, this.size = 34});

  @override
  Widget build(BuildContext context) {
    final isWhite = piece == piece.toUpperCase();
    final symbol = _symbol(piece);

    // Scale outline & shadow proportionally
    final outlineSize = size * 1.06;
    final shadowBlur = size * 0.12;
    final shadowOffset = size * 0.06;

    return SizedBox(
      width: size * 1.1,
      height: size * 1.1,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outline/shadow layer for crisp look
          Text(
            symbol,
            style: TextStyle(
              fontSize: outlineSize,
              color: isWhite
                  ? BoardColors.pieceWhiteOutline
                  : BoardColors.pieceBlackOutline,
              fontFamilyFallback: const [
                'Noto Sans Symbols',
                'Segoe UI Symbol'
              ],
              height: 1.0,
            ),
          ),
          // Main piece layer
          Text(
            symbol,
            style: TextStyle(
              fontSize: size,
              color: isWhite ? BoardColors.pieceWhite : BoardColors.pieceBlack,
              fontFamilyFallback: const [
                'Noto Sans Symbols',
                'Segoe UI Symbol'
              ],
              height: 1.0,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(isWhite ? 0.35 : 0.55),
                  blurRadius: shadowBlur,
                  offset: Offset(0, shadowOffset),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _symbol(String p) {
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
    return map[p] ?? '';
  }
}
