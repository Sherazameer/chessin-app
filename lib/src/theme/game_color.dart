// lib/theme/game_color.dart
import 'package:flutter/material.dart';

/// Chess board colors — picture ke mutabiq light/steel blue theme
class BoardColors {
  // Board squares (light blue / slate blue)
  static const Color light = Color(0xFFC7DAF2);
  static const Color dark = Color(0xFF6E94BE);

  // Highlights
  static const Color selected = Color(0xFFF6D55C); // yellow
  static const Color possible = Color(0xFF56B87A); // green dot/tint
  static const Color lastMove = Color(0xFFF6D55C); // yellow tint
  static const Color check = Color(0xFFE53935); // red

  // Pieces
  static const Color pieceWhite = Color.fromARGB(255, 203, 153, 153);
  static const Color pieceBlack = Color(0xFF0E1726);
  static const Color pieceWhiteOutline = Color(0xFF1E4E8C);
  static const Color pieceBlackOutline = Color(0xFFFFFFFF);

  // Board frame/glow
  static const Color boardFrameGlow = Color(0xFF8AB4E8);
  static const Color boardFrameInner = Color(0xFFB6D0F0);
}
