import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class MoveHistoryBar extends StatelessWidget {
  final List<String> moves; // e.g. ['1. e4 e5', '2. Nf3 Nc6', ...]

  const MoveHistoryBar({super.key, this.moves = const []});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.55),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.85), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const Text(
            'Moves',
            style: TextStyle(
              color: AppTheme.primaryBlue,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  if (moves.isEmpty)
                    const Text(
                      '1. e4 e5  •  2. Nf3 Nc6  •  3. Bb5 a6  •  4. Ba4 Nf6',
                      style: TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  else
                    ...moves.map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          m,
                          style: const TextStyle(
                            color: AppTheme.textDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
