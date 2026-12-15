import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class LiveTournamentCard extends StatelessWidget {
  const LiveTournamentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.glassCardDecoration(radius: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.15),
                border: Border.all(color: Colors.redAccent),
                borderRadius: BorderRadius.circular(5)),
            child: const Text('LIVE',
                style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 10)),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('LIVE • Tournament',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 9)),
                Text('Blitz Grand Prix',
                    style: TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
                Text('\$5,000 Prize Pool',
                    style: TextStyle(
                        color: AppTheme.primaryBlue,
                        fontSize: 11,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 2),
                Text('128 players • Round 4/6',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 9)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: AppTheme.blueButtonDecoration(radius: 7),
            child: const Text('Join',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 11)),
          )
        ],
      ),
    );
  }
}
