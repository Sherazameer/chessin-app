import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/WebSocket/WebSocket.dart';

class DailyPuzzleCard extends StatelessWidget {
  const DailyPuzzleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.glassCardDecoration(radius: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                    color: AppTheme.accentBlue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(7)),
                child: const Icon(Icons.extension,
                    color: AppTheme.primaryBlue, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Daily Puzzle',
                        style: TextStyle(
                            color: AppTheme.textDark,
                            fontSize: 14,
                            fontWeight: FontWeight.bold)),
                    Text('Mate in 2',
                        style: TextStyle(
                            color: AppTheme.primaryBlue, fontSize: 11)),
                    SizedBox(height: 2),
                    Text('Solve to earn +50 coins',
                        style:
                            TextStyle(color: AppTheme.textMuted, fontSize: 9)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _timeChip('02d'),
                  const SizedBox(width: 4),
                  _timeChip('14h'),
                  const SizedBox(width: 4),
                  _timeChip('32m'),
                  const SizedBox(width: 4),
                  _timeChip('10s'),
                ],
              ),
              GestureDetector(
                onTap: () {
                  context
                      .read<WebSocket>()
                      .sendMessage({"message": "Solving Puzzle!"});
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('WebSocket message sent!'),
                      duration: Duration(seconds: 1)));
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: AppTheme.blueButtonDecoration(radius: 7),
                  child: const Text('Solve',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.45),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.white70)),
      child: Text(text,
          style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 9,
              fontWeight: FontWeight.bold)),
    );
  }
}
