import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class PlayerBar extends StatelessWidget {
  final String name;
  final int rating;
  final int seconds;
  final bool isMe;
  final bool isActiveTurn;
  final String? statusText; // e.g. "Your turn • Move as White"

  const PlayerBar({
    super.key,
    required this.name,
    required this.rating,
    required this.seconds,
    required this.isMe,
    this.isActiveTurn = false,
    this.statusText,
  });

  @override
  Widget build(BuildContext context) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xCCFFFFFF), Color(0x88DCEBFA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.85), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withOpacity(0.15),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryBlue.withOpacity(0.25),
                  blurRadius: 8,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 22,
              backgroundColor: AppTheme.lightBlue,
              child: Icon(Icons.person, color: AppTheme.primaryBlue, size: 26),
            ),
          ),
          const SizedBox(width: 10),

          // Name + rating
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$rating • Rating',
                style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          // Center status pill (agar diya ho)
          if (statusText != null) ...[
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withOpacity(0.9)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.my_location,
                        size: 13, color: AppTheme.primaryBlue),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        statusText!,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else
            const Spacer(),

          // Clock pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(isActiveTurn ? 0.85 : 0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isActiveTurn ? AppTheme.primaryBlue : Colors.white,
                width: isActiveTurn ? 2 : 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryBlue.withOpacity(0.12),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time,
                    size: 15, color: AppTheme.primaryBlue),
                const SizedBox(width: 5),
                Text(
                  '$m:$s',
                  style: const TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
