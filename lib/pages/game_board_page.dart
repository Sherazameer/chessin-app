// lib/pages/game_board_page.dart
import 'package:flutter/material.dart';

class GameBoardPage extends StatelessWidget {
  const GameBoardPage({super.key});

  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color cardBgColor = Color(0xFF0A1711);
  static const Color textMuted = Color(0xFF6B8A76);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar (Opponent)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Magnus', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Icon(Icons.star, color: goldColor, size: 12),
                          SizedBox(width: 4),
                          Text('2150 Rating', style: TextStyle(color: textMuted, fontSize: 12)),
                        ],
                      )
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    decoration: BoxDecoration(
                      color: cardBgColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: goldColor.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: const [
                        Text('04:32', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(width: 4),
                        Icon(Icons.access_time, color: goldColor, size: 16),
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Turn indicator
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: cardBgColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: const Text('Your turn — Move as White', style: TextStyle(color: textMuted, fontSize: 11)),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Chess Board
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    margin: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: goldColor, width: 4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // Placeholder for the actual Chess Board Widget
                    child: const Center(child: Text('Chess Board UI', style: TextStyle(color: Colors.white54))),
                  ),
                ),
              ),
            ),

            // Moves List
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                children: [
                  const Text('Moves', style: TextStyle(color: textMuted, fontSize: 12)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: const [
                          Text('1. e4 e5  •  2. Nf3 Nc6  •  3. Bb5 a6', style: TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'monospace')),
                          SizedBox(width: 10),
                          Text('4. Ba4 Nf6', style: TextStyle(color: goldColor, fontSize: 13, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Player (You)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: goldColor.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Alex (You)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Icon(Icons.star, color: goldColor, size: 12),
                          SizedBox(width: 4),
                          Text('1842 Rating', style: TextStyle(color: textMuted, fontSize: 12)),
                        ],
                      )
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    decoration: BoxDecoration(
                      color: goldColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: const [
                        Text('05:10', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(width: 4),
                        Icon(Icons.access_time, color: Colors.black, size: 16),
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Action Buttons (Row 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionIcon(Icons.flag, 'Resign'),
                  _buildActionIcon(Icons.handshake, 'Draw Offer'),
                  _buildActionIcon(Icons.undo, 'Undo'),
                  _buildActionIcon(Icons.chat_bubble, 'Chat'),
                  _buildActionIcon(Icons.settings, 'Settings'),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Action Buttons (Row 2)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: goldColor,
                        side: BorderSide(color: goldColor.withOpacity(0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.flag, size: 20),
                      label: const Text('Resign', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: goldColor,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.handshake, size: 20),
                      label: const Text('Draw Offer', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cardBgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white12),
          ),
          child: Icon(icon, color: goldColor, size: 24),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: textMuted, fontSize: 10)),
      ],
    );
  }
}