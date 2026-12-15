import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class ArenaCard extends StatelessWidget {
  final VoidCallback onPlayTap;

  const ArenaCard({super.key, required this.onPlayTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
      decoration: AppTheme.glassCardDecoration(radius: 16),
      child: Column(
        children: [
          const Icon(Icons.grid_on, size: 64, color: AppTheme.primaryBlue),
          const SizedBox(height: 12),
          const Text('Arena Battle Ready',
              style: TextStyle(
                  color: AppTheme.primaryBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: onPlayTap,
            child: Container(
              width: 170,
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: AppTheme.blueButtonDecoration(radius: 24),
              child: const Center(
                child: Text('Play Online',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
