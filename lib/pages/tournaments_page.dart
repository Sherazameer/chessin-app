// lib/pages/tournaments_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/pages/home_page.dart';
import 'package:chess_app/pages/play_page.dart';
import 'package:chess_app/pages/friends_page.dart';
import 'package:chess_app/pages/profile_page.dart';

class TournamentsPage extends StatelessWidget {
  const TournamentsPage({super.key});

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
                children: [
                  Row(
                    children: const [
                      Icon(Icons.sports_esports, color: goldColor, size: 28),
                      SizedBox(width: 8),
                      Text('Chessin', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    width: 200,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: goldColor.withOpacity(0.4))),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: goldColor, size: 20),
                        SizedBox(width: 8),
                        Text('Search tournaments...', style: TextStyle(color: textMuted, fontSize: 13)),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ... [Tournament Banner Code] ...
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [const Color(0xFF0F2B1E), cardBgColor], begin: Alignment.topLeft, end: Alignment.bottomRight),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: goldColor.withOpacity(0.5)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.redAccent)),
                                child: const Text('• LIVE •', style: TextStyle(color: Colors.redAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                              const Spacer(),
                              Row(
                                children: const [
                                  Icon(Icons.people, color: textMuted, size: 14),
                                  SizedBox(width: 4),
                                  Text('2,340 players joined', style: TextStyle(color: textMuted, fontSize: 11)),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text('Blitz Grand Prix — Weekend Special', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Prize Pool', style: TextStyle(color: textMuted, fontSize: 11)),
                                  Row(
                                    children: [
                                      Icon(Icons.attach_money, color: goldColor, size: 16),
                                      Text('\$5,000', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                    ],
                                  )
                                ],
                              ),
                              const Spacer(),
                              Column(
                                children: const [
                                  Text('Ends in', style: TextStyle(color: textMuted, fontSize: 11)),
                                  SizedBox(height: 4),
                                  Row(
                                    children: [
                                      _TimeBox(value: '02', label: 'h'),
                                      SizedBox(width: 4),
                                      _TimeBox(value: '14', label: 'm'),
                                      SizedBox(width: 4),
                                      _TimeBox(value: '35', label: 's'),
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: goldColor, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                              onPressed: () {},
                              child: const Text('Join Now', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTab('Live', true),
                        _buildTab('Upcoming', false),
                        _buildTab('Finished', false),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text('Tournaments', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    _buildTournamentCard(title: 'Weekend Grand Prix', status: 'LIVE', statusColor: Colors.redAccent, entry: '100 coins', prize: '3,000 coins', players: '1,120', time: 'Ends in 1h 32m', btnText: 'Join'),
                    const SizedBox(height: 10),
                    _buildTournamentCard(title: 'Blitz Championship', status: 'UPCOMING', statusColor: Colors.greenAccent, entry: 'Free', prize: '2,000 coins', players: '856', time: 'Starts in 05:12:20', btnText: 'Register'),
                    const SizedBox(height: 10),
                    _buildTournamentCard(title: 'Rapid Masters', status: 'UPCOMING', statusColor: Colors.greenAccent, entry: '50 coins', prize: '1,500 coins', players: '412', time: 'Starts in 1d 03:45', btnText: 'Register'),
                    const SizedBox(height: 20),
                    const Text('My Tournaments', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white12)),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Your Current Rank', style: TextStyle(color: textMuted, fontSize: 12)),
                              Text('#24', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold)),
                              Text('Weekend Grand Prix • 2 Wins • 1 Loss • +85 Points', style: TextStyle(color: Colors.white70, fontSize: 10)),
                            ],
                          ),
                          const Spacer(),
                          Column(
                            children: [
                              Container(
                                width: 80,
                                height: 6,
                                decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(3)),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Container(width: 40, decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(3))),
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text('78 points to Top 10', style: TextStyle(color: Colors.white54, fontSize: 9)),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Leaderboard Preview', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('See all', style: TextStyle(color: goldColor, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildLeaderboardCard('#1', '@MagnusC', '2480 pts', Colors.amber),
                        const SizedBox(width: 10),
                        _buildLeaderboardCard('#2', '@QueenGambit', '2310 pts', Colors.grey),
                        const SizedBox(width: 10),
                        _buildLeaderboardCard('#3', '@RookStar', '2195 pts', Colors.brown),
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
      bottomNavigationBar: _buildBottomNavBar(context), // ✅ Added
    );
  }

  Widget _buildTab(String text, bool isActive) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: isActive ? goldColor : cardBgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: isActive ? goldColor : Colors.white24)),
        child: Center(child: Text(text, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontWeight: FontWeight.bold, fontSize: 13))),
      ),
    );
  }

  Widget _buildTournamentCard({required String title, required String status, required Color statusColor, required String entry, required String prize, required String players, required String time, required String btnText}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
                child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoRow(Icons.monetization_on, 'Entry: $entry'),
              _buildInfoRow(Icons.emoji_events, 'Prize: $prize'),
              _buildInfoRow(Icons.people, '$players players'),
              _buildInfoRow(Icons.access_time, time),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(6)),
              child: Text(btnText, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: goldColor, size: 12),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(color: textMuted, fontSize: 10)),
      ],
    );
  }

  Widget _buildLeaderboardCard(String rank, String name, String pts, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: color.withOpacity(0.5))),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle),
              child: Text(rank, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(pts, style: const TextStyle(color: textMuted, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  // ✅ Bottom Nav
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
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PlayPage())),
            child: _buildNavItem(Icons.sports_esports, 'Play', false),
          ),
          _buildNavItem(Icons.emoji_events, 'Tournaments', true),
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

class _TimeBox extends StatelessWidget {
  final String value;
  final String label;
  const _TimeBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white12)),
      child: Text('$value$label', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}