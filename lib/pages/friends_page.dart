// lib/pages/friends_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/pages/home_page.dart';
import 'package:chess_app/pages/play_page.dart';
import 'package:chess_app/pages/tournaments_page.dart';
import 'package:chess_app/pages/profile_page.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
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
            _buildAppBar(),
            _buildTabs(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Online Friends — 5 online', 'See all'),
                    const SizedBox(height: 10),
                    _buildOnlineFriendsList(),
                    const SizedBox(height: 25),
                    _buildSectionTitle('Friend Requests — 2', 'See all'),
                    const SizedBox(height: 10),
                    _buildFriendRequests(),
                    const SizedBox(height: 25),
                    _buildSectionTitle('Suggested Friends', 'See all'),
                    const SizedBox(height: 10),
                    _buildInviteCard(),
                    const SizedBox(height: 15),
                    _buildSuggestedFriends(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context), // ✅ Fixed
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.sports_esports, color: goldColor, size: 28),
              const SizedBox(width: 8),
              const Text('Chessin', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: const [
                    Icon(Icons.add, color: Colors.black, size: 16),
                    SizedBox(width: 4),
                    Text('Add Friend', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(25), border: Border.all(color: goldColor.withOpacity(0.4))),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Search friends...',
                hintStyle: TextStyle(color: textMuted, fontSize: 14),
                border: InputBorder.none,
                icon: Icon(Icons.search, color: goldColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTabButton('Online', true),
          _buildTabButton('All Friends', false),
          _buildTabButton('Requests', false),
        ],
      ),
    );
  }

  Widget _buildTabButton(String text, bool isActive) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: isActive ? goldColor : cardBgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: isActive ? goldColor : Colors.white24)),
        child: Center(child: Text(text, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontWeight: FontWeight.bold, fontSize: 13))),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        if (action.isNotEmpty) Text(action, style: const TextStyle(color: goldColor, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildOnlineFriendsList() {
    final List<Map<String, dynamic>> friends = [
      {'name': 'Maya', 'rating': '2310 Rating', 'online': true},
      {'name': 'Leo', 'rating': '1842 Rating', 'online': true},
      {'name': 'Sofia', 'rating': '2054 Rating', 'online': true},
      {'name': 'Jasper', 'rating': '1765 Rating', 'online': true},
    ];

    return Column(
      children: friends.map((friend) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.2))),
          child: Row(
            children: [
              Stack(
                children: [
                  const CircleAvatar(radius: 25, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white54)),
                  if (friend['online'])
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle, border: Border.all(color: cardBgColor, width: 2)),
                      ),
                    )
                ],
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(friend['name'], style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_border, color: goldColor, size: 14),
                        const SizedBox(width: 4),
                        Text(friend['rating'], style: const TextStyle(color: textMuted, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(8)),
                child: const Text('Challenge', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFriendRequests() {
    final List<Map<String, dynamic>> requests = [
      {'name': 'Nina', 'time': 'Requested 10m ago', 'rating': '1920 Rating'},
      {'name': 'Elias', 'time': 'Requested 1h ago', 'rating': '1678 Rating'},
    ];

    return Column(
      children: requests.map((req) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.2))),
          child: Row(
            children: [
              const CircleAvatar(radius: 25, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white54)),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(req['name'], style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('${req['time']} • ${req['rating']}', style: const TextStyle(color: textMuted, fontSize: 11)),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(8)),
                    child: const Text('Accept', style: TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: goldColor.withOpacity(0.5))),
                    child: const Text('Decline', style: TextStyle(color: goldColor, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInviteCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [const Color(0xFF0F2B1E), cardBgColor], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: goldColor.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.share, color: goldColor, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Invite Friends', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Invite friends and earn 100 coins for each friend who joins!', style: TextStyle(color: textMuted, fontSize: 11)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white12)),
                  child: const Text('https://chessin.app/invite/ALEX27', style: TextStyle(color: Colors.white70, fontSize: 10)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(color: goldColor, borderRadius: BorderRadius.circular(8)),
            child: const Text('Share Invite', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildSuggestedFriends() {
    final List<Map<String, dynamic>> suggested = [
      {'name': 'Clara', 'rating': '2100 Rating'},
      {'name': 'Dylan', 'rating': '1789 Rating'},
      {'name': 'Luna', 'rating': '2012 Rating'},
    ];

    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: suggested.length,
        itemBuilder: (context, index) {
          final friend = suggested[index];
          return Container(
            width: 110,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: cardBgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: goldColor.withOpacity(0.2))),
            child: Column(
              children: [
                const CircleAvatar(radius: 25, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white54)),
                const SizedBox(height: 8),
                Text(friend['name'], style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(friend['rating'], style: const TextStyle(color: textMuted, fontSize: 10)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: Colors.transparent, border: Border.all(color: goldColor), borderRadius: BorderRadius.circular(15)),
                  child: Row(
                    children: const [
                      Icon(Icons.add, color: goldColor, size: 12),
                      SizedBox(width: 4),
                      Text('Add', style: TextStyle(color: goldColor, fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),
          );
        },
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
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const TournamentsPage())),
            child: _buildNavItem(Icons.emoji_events, 'Tournaments', false),
          ),
          _buildNavItem(Icons.people, 'Friends', true), // Active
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