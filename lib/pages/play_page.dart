// lib/pages/play_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/pages/home_page.dart';
import 'package:chess_app/pages/tournaments_page.dart';
import 'package:chess_app/pages/friends_page.dart';
import 'package:chess_app/pages/profile_page.dart';

class PlayPage extends StatelessWidget {
  const PlayPage({super.key});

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
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.sports_esports, color: goldColor, size: 28),
                      SizedBox(width: 8),
                      Text('Chessin', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(border: Border.all(color: goldColor.withOpacity(0.5)), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: const [
                        Icon(Icons.star, color: goldColor, size: 14),
                        SizedBox(width: 4),
                        Text('1842 Rating', style: TextStyle(color: goldColor, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    const Text('Choose Game Mode', style: TextStyle(color: goldColor, fontSize: 22, fontWeight: FontWeight.bold)),
                    const Text('Select how you want to play', style: TextStyle(color: textMuted, fontSize: 12)),
                    const SizedBox(height: 20),
                    _buildModeCard(icon: Icons.public, title: 'Play Online', subtitle: 'Match with players worldwide • Live', buttonText: 'Play'),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.3))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.smart_toy, color: goldColor, size: 30),
                              SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Play vs Computer', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                  Text('Challenge the AI engine', style: TextStyle(color: textMuted, fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildLevelChip('Easy', false),
                              _buildLevelChip('Medium', true),
                              _buildLevelChip('Hard', false),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.3))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.people, color: goldColor, size: 30),
                              SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Play with Friends', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                  Text('Invite a friend using code', style: TextStyle(color: textMuted, fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white12)),
                                  child: const Text('CODE: CHESS-27K9', style: TextStyle(color: Colors.white, fontFamily: 'monospace')),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: goldColor)),
                                child: const Text('Copy', style: TextStyle(color: goldColor)),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.3))),
                      child: Row(
                        children: [
                          const Icon(Icons.extension, color: goldColor, size: 30),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('Daily Puzzle', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                Text('Solve today • +50 coins reward • 18h remaining', style: TextStyle(color: textMuted, fontSize: 12)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]), borderRadius: BorderRadius.circular(8)),
                            child: const Text('Solve', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Time Control', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const Text('Select match duration', style: TextStyle(color: textMuted, fontSize: 12)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTimeChip('Bullet\n1 min', false),
                        _buildTimeChip('Blitz\n5 min', true),
                        _buildTimeChip('Rapid\n10 min', false),
                        _buildTimeChip('Classical\n30 min', false),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF0F2B1E), Color(0xFF06130E)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: goldColor.withOpacity(0.3)),
                      ),
                      child: Column(
                        children: [
                          const Text('Opponent Matching', style: TextStyle(color: goldColor, fontSize: 20, fontWeight: FontWeight.bold)),
                          const Text('Searching for opponent...', style: TextStyle(color: textMuted, fontSize: 12)),
                          const SizedBox(height: 20),
                          const Icon(Icons.radar, color: goldColor, size: 60),
                          const SizedBox(height: 20),
                          const Text('Live players online: 12,458', style: TextStyle(color: Colors.white, fontSize: 14)),
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]), borderRadius: BorderRadius.circular(30)),
                            child: const Center(child: Text('Quick Play', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18))),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(30), border: Border.all(color: goldColor)),
                            child: const Center(child: Text('+ Create Custom Game', style: TextStyle(color: goldColor, fontWeight: FontWeight.bold, fontSize: 16))),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context), // ✅ Added Bottom Nav
    );
  }

  Widget _buildModeCard({required IconData icon, required String title, required String subtitle, required String buttonText}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.5))),
      child: Row(
        children: [
          Icon(icon, color: goldColor, size: 40),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: textMuted, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]), borderRadius: BorderRadius.circular(8)),
            child: Text(buttonText, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildLevelChip(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(color: isActive ? goldColor : Colors.transparent, borderRadius: BorderRadius.circular(20), border: Border.all(color: isActive ? goldColor : Colors.white24)),
      child: Text(text, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }

  Widget _buildTimeChip(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(color: isActive ? goldColor : cardBgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: isActive ? goldColor : Colors.white24)),
      child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  // ✅ Custom Bottom Navigation Bar
  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage())),
            child: _buildNavItem(Icons.home, 'Home', false),
          ),
          _buildNavItem(Icons.sports_esports, 'Play', true),
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const TournamentsPage())),
            child: _buildNavItem(Icons.emoji_events, 'Tournaments', false),
          ),
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FriendsPage())),
            child: _buildNavItem(Icons.people, 'Friends', false),
          ),
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProfilePage())),
            child: _buildNavItem(Icons.person, 'Profile', false),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: isActive ? goldColor : Colors.transparent, borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? Colors.black : Colors.white54, size: 22),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: isActive ? Colors.black : Colors.white54, fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}