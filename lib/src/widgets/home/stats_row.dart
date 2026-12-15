import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _statCard('Wins', '127', '+12 week', Icons.emoji_events),
        _statCard('Rating', '1842', '+24 today', Icons.gps_fixed),
        _statCard('Streak', '5', 'Best: 9', Icons.local_fire_department),
      ],
    );
  }

  Widget _statCard(String title, String value, String subtitle, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: AppTheme.glassCardDecoration(radius: 12),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.primaryBlue, size: 20),
            const SizedBox(height: 6),
            Text(title,
                style:
                    const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(
                    color: AppTheme.primaryBlue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(subtitle,
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 9)),
          ],
        ),
      ),
    );
  }
}
