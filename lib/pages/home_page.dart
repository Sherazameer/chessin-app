// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/Api/authentication.dart';
import 'package:chess_app/WebSocketService/WebSocketService.dart';
import 'package:chess_app/pages/profile_page.dart';
import 'package:chess_app/pages/play_page.dart';          // ✅ Added
import 'package:chess_app/pages/tournaments_page.dart';   // ✅ Added
import 'package:chess_app/pages/friends_page.dart';       // ✅ Added

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final wsService = WebSocketService();
  final List<String> _messages = [];
  
  // Theme Colors
  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color cardBgColor = Color(0xFF0A1711);
  static const Color textMuted = Color(0xFF6B8A76);

  @override
  void initState() {
    super.initState();
    wsService.connect();
    wsService.messages.listen((data) {
      if (mounted) {
        setState(() {
          _messages.add(data.toString());
        });
      }
    });
  }

  @override
  void dispose() {
    wsService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildArenaCard(),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatCard('Wins', '127', '+12 week', Icons.emoji_events),
                        _buildStatCard('Rating', '1842', '+24 today', Icons.gps_fixed),
                        _buildStatCard('Streak', '5', 'Best: 9', Icons.local_fire_department),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildRankingCard(),
                    const SizedBox(height: 20),
                    _buildLiveTournamentCard(),
                    const SizedBox(height: 25),
                    _buildSectionHeader('Daily Puzzle', 'See all'),
                    const SizedBox(height: 10),
                    _buildDailyPuzzleCard(context),
                    const SizedBox(height: 25),
                    _buildSectionHeader('Friends Online', 'See all'),
                    const SizedBox(height: 15),
                    _buildFriendsList(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.sports_esports, color: goldColor, size: 32),
              SizedBox(width: 8),
              Text('Chessin', style: TextStyle(color: goldColor, fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'serif', letterSpacing: 1.2)),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: cardBgColor,
                border: Border.all(color: goldColor.withOpacity(0.4)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AuthManager.username ?? 'Alex', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(height: 2),
                      Row(
                        children: const [
                          Icon(Icons.star, color: goldColor, size: 10),
                          SizedBox(width: 4),
                          Text('1842 Rating', style: TextStyle(color: textMuted, fontSize: 10)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: goldColor, width: 1.5)),
                    child: const CircleAvatar(radius: 16, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white, size: 20)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArenaCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF0F1A14), Color(0xFF0A1711)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: goldColor.withOpacity(0.3), width: 1),
      ),
      child: Column(
        children: [
          const Icon(Icons.grid_on, size: 90, color: goldColor),
          const SizedBox(height: 20),
          const Text('Arena Battle Ready', style: TextStyle(color: goldColor, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'serif')),
          const SizedBox(height: 20),
          Container(
            width: 200,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: goldColor.withOpacity(0.3), blurRadius: 10, spreadRadius: 1)],
            ),
            child: const Center(child: Text('Play Online', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16))),
          )
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.2))),
        child: Column(
          children: [
            Icon(icon, color: goldColor, size: 24),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(color: goldColor, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: textMuted, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildRankingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
      child: Row(
        children: [
          const Icon(Icons.military_tech, color: goldColor, size: 45),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Your Ranking', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('#342', style: TextStyle(color: goldColor, fontSize: 28, fontWeight: FontWeight.bold)),
                Text('Top 2.3% of players', style: TextStyle(color: textMuted, fontSize: 11)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 100,
                height: 6,
                decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(3)),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(width: 60, decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(3))),
                ),
              ),
              const SizedBox(height: 5),
              const Text('1,158 points to Top 100', style: TextStyle(color: Colors.white, fontSize: 9)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildLiveTournamentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.3))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.2), border: Border.all(color: Colors.redAccent), borderRadius: BorderRadius.circular(6)),
            child: const Text('LIVE', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('LIVE • Tournament', style: TextStyle(color: goldColor, fontSize: 10)),
                Text('Blitz Grand Prix', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('\$5,000 Prize Pool', style: TextStyle(color: goldColor, fontSize: 13, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('128 players competing now • Round 4/6', style: TextStyle(color: textMuted, fontSize: 10)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]), borderRadius: BorderRadius.circular(8)),
            child: const Text('Join Now', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
          )
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(action, style: const TextStyle(color: goldColor, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildDailyPuzzleCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: goldColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.extension, color: goldColor, size: 30),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Daily Puzzle', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('Mate in 2', style: TextStyle(color: goldColor, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('Solve to earn +50 coins • Reward available for 18h', style: TextStyle(color: textMuted, fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildTimeChip('02d'),
                  const SizedBox(width: 5),
                  _buildTimeChip('14h'),
                  const SizedBox(width: 5),
                  _buildTimeChip('32m'),
                  const SizedBox(width: 5),
                  _buildTimeChip('10s'),
                ],
              ),
              GestureDetector(
                onTap: () {
                  wsService.sendMessage({"message": "Solving Puzzle!"});
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('WebSocket message sent for Puzzle!'), duration: Duration(seconds: 1)));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3E5AB), Color(0xFFD4AF37)]), borderRadius: BorderRadius.circular(8)),
                  child: const Text('Solve', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          const Text('Prize Pool: 10,000 coins • 512 slots', style: TextStyle(color: Colors.white54, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildTimeChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white24)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildFriendsList() {
    final List<Map<String, dynamic>> friends = [
      {'name': 'Maya', 'online': true},
      {'name': 'Leo', 'online': true},
      {'name': 'Sofia', 'online': true},
      {'name': 'Jasper', 'online': true},
      {'name': 'Nina', 'online': true},
    ];

    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final String friendName = friends[index]['name'] as String;
          final bool isOnline = friends[index]['online'] as bool;

          return Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(radius: 25, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                    if (isOnline)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle, border: Border.all(color: bgColor, width: 2)),
                        ),
                      )
                  ],
                ),
                const SizedBox(height: 6),
                Text(friendName, style: const TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }

  // ✅ FIXED BOTTOM NAV BAR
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
          _buildNavItem(Icons.home, 'Home', true),
          
          // Navigate to Play Page
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PlayPage())),
            child: _buildNavItem(Icons.sports_esports, 'Play', false),
          ),
          
          // Navigate to Tournaments Page
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const TournamentsPage())),
            child: _buildNavItem(Icons.emoji_events, 'Tournaments', false),
          ),
          
          // Navigate to Friends Page
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FriendsPage())),
            child: _buildNavItem(Icons.people, 'Friends', false),
          ),
          
          // Navigate to Profile Page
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
          Text(
            label,
            style: TextStyle(color: isActive ? Colors.black : Colors.white54, fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}