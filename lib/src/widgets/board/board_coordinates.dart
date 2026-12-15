import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class BoardCoordinates extends StatelessWidget {
  final bool isBottom;

  const BoardCoordinates({super.key, this.isBottom = true});

  @override
  Widget build(BuildContext context) {
    final labels = isBottom
        ? ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h']
        : ['8', '7', '6', '5', '4', '3', '2', '1'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: labels
          .map((l) => Text(l,
              style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.bold)))
          .toList(),
    );
  }
}
