import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class RankingCard extends StatelessWidget {
  const RankingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.glassCardDecoration(radius: 12),
      child: Row(
        children: [
          const Icon(Icons.military_tech,
              color: AppTheme.primaryBlue, size: 36),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Ranking',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                Text('#342',
                    style: TextStyle(
                        color: AppTheme.primaryBlue,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text('Top 2.3% of players',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 9)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 80,
                height: 5,
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(3)),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                      width: 48,
                      decoration: BoxDecoration(
                          color: AppTheme.accentBlue,
                          borderRadius: BorderRadius.circular(3))),
                ),
              ),
              const SizedBox(height: 4),
              const Text('1,158 pts to Top 100',
                  style: TextStyle(color: AppTheme.textDark, fontSize: 8)),
            ],
          )
        ],
      ),
    );
  }
}
