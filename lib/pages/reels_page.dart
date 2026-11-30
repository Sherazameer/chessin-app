// lib/pages/reels_page.dart
import 'package:flutter/material.dart';

class ReelsPage extends StatelessWidget {
  const ReelsPage({super.key});

  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color cardBgColor = Color(0xFF0A1711);
  static const Color textMuted = Color(0xFF6B8A76);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Chessin Reels ✨', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: goldColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.search, color: goldColor),
                  )
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // Main Reel Card
                    Container(
                      height: 400,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: const DecorationImage(
                          image: NetworkImage('https://images.unsplash.com/photo-1528819622765-d6bcf132f793?q=80&w=1000&auto=format&fit=crop'), // Placeholder chess image
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          // Gradient Overlay
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: LinearGradient(
                                colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                          ),
                          // Title
                          const Positioned(
                            top: 20,
                            left: 20,
                            child: Text(
                              'I just won against\nMagnus! 🏆',
                              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
                            ),
                          ),
                          // User Info
                          Positioned(
                            top: 100,
                            left: 20,
                            child: Row(
                              children: [
                                const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.grey,
                                  child: Icon(Icons.person, color: Colors.white, size: 20),
                                ),
                                const SizedBox(width: 8),
                                const Text('by Alex • 2m ago', style: TextStyle(color: Colors.white70, fontSize: 12)),
                              ],
                            ),
                          ),
                          // Side Actions
                          Positioned(
                            right: 10,
                            bottom: 80,
                            child: Column(
                              children: [
                                _buildReelAction(Icons.favorite, '1.2K'),
                                const SizedBox(height: 20),
                                _buildReelAction(Icons.comment, '234'),
                                const SizedBox(height: 20),
                                _buildReelAction(Icons.share, 'Share'),
                                const SizedBox(height: 20),
                                _buildReelAction(Icons.bookmark, 'Save'),
                              ],
                            ),
                          ),
                          // Play Button
                          const Center(
                            child: Icon(Icons.play_circle_fill, color: Colors.white, size: 60),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Share Your Win
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: cardBgColor,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: goldColor.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Share Your Win 📸', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.black45,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.white12),
                                  ),
                                  child: const Text('Write caption...', style: TextStyle(color: textMuted, fontSize: 13)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                                decoration: BoxDecoration(
                                  color: goldColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('Share to Feed', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Other Wins
                    const Text('Other Wins', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildOtherWin('Checkmate!', 'vs Leo • 12m ago'),
                        _buildOtherWin('Brilliant Sacrifice', 'vs Sofia • 1h ago'),
                        _buildOtherWin('Puzzle Master Win', 'vs Jasper • 2h ago'),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReelAction(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            shape: BoxShape.circle,
            border: Border.all(color: goldColor.withOpacity(0.5)),
          ),
          child: Icon(icon, color: goldColor, size: 24),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildOtherWin(String title, String subtitle) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: goldColor.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.black45,
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Center(child: Icon(Icons.play_circle_outline, color: goldColor)),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          Text(subtitle, style: const TextStyle(color: textMuted, fontSize: 8), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}