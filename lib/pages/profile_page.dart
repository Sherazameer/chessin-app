// lib/pages/profile_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/Api/UserApi.dart';
import 'package:chess_app/src/Api/AccountApi.dart';
import 'package:chess_app/src/Api/AuthApi.dart';
import 'package:chess_app/src/Api/authentication.dart';
import 'package:chess_app/pages/login_page.dart';
import 'package:chess_app/pages/home_page.dart';
import 'package:chess_app/pages/play_page.dart';
import 'package:chess_app/pages/tournaments_page.dart';
import 'package:chess_app/pages/friends_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _postController = TextEditingController();

  bool _loading = false;
  bool _hasAccount = false;
  
  // Theme Colors
  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color cardBgColor = Color(0xFF0A1711);
  static const Color textMuted = Color(0xFF6B8A76);

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final userRes = await UserApi.me();
      if (userRes.containsKey('id')) {
        _firstNameController.text = userRes['first_name'] ?? '';
        _lastNameController.text = userRes['last_name'] ?? '';
        _emailController.text = userRes['email'] ?? '';
      }

      final accRes = await AccountApi.myAccount();
      if (accRes.containsKey('id')) {
        _hasAccount = true;
        _phoneController.text = accRes['phone'] ?? '';
        _addressController.text = accRes['address'] ?? '';
        _postController.text = accRes['post'] ?? '';
      } else {
        _hasAccount = false;
      }
    } catch (e) {
      _showError('Failed to load data');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _updateUser() async {
    setState(() => _loading = true);
    try {
      final res = await UserApi.update(AuthManager.userId!, {
        'first_name': _firstNameController.text,
        'last_name': _lastNameController.text,
        'email': _emailController.text,
      });
      if (!res.containsKey('error')) {
        _showSuccess('Profile updated successfully');
      } else {
        _showError(res['error']);
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _saveAccount() async {
    setState(() => _loading = true);
    final body = {
      'phone': _phoneController.text,
      'address': _addressController.text,
      'post': _postController.text,
    };
    try {
      Map<String, dynamic> res;
      if (_hasAccount) {
        res = await AccountApi.partialUpdate(1, body); // Assuming ID 1
      } else {
        res = await AccountApi.create(body);
        if (!res.containsKey('error')) {
          setState(() => _hasAccount = true);
        }
      }

      if (res.containsKey('error')) {
        _showError(res['error']);
      } else {
        _showSuccess(_hasAccount ? 'Account saved' : 'Account created');
        _loadData();
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  void _showSuccess(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.green));
  }

  Future<void> _logout() async {
    await AuthApi.logout();
    if (mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ─── Custom App Bar ───
            _buildAppBar(context),

            // ─── Main Scrollable Content ───
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator(color: goldColor))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Profile Header
                          _buildProfileHeader(),
                          const SizedBox(height: 20),

                          // 2. Rating & Location Chips
                          _buildRatingAndLocation(),
                          const SizedBox(height: 20),

                          // 3. Stats Grid (Wins, Losses, Draws)
                          _buildMainStats(),
                          const SizedBox(height: 15),

                          // 4. Secondary Stats (Win Rate, Best Streak)
                          _buildSecondaryStats(),
                          const SizedBox(height: 25),

                          // 5. Rating Progress Chart
                          _buildSectionHeader('Rating Progress', 'Last 30 days'),
                          const SizedBox(height: 10),
                          _buildRatingChart(),
                          const SizedBox(height: 25),

                          // 6. Achievements
                          _buildSectionHeader('Achievements', 'See all'),
                          const SizedBox(height: 10),
                          _buildAchievements(),
                          const SizedBox(height: 25),

                          // 7. Recent Games
                          _buildSectionHeader('Recent Games', 'See all'),
                          const SizedBox(height: 10),
                          _buildRecentGames(),
                          const SizedBox(height: 20),

                          // 8. Action Buttons (Share & Settings)
                          _buildActionButtons(),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
      
      // ─── Custom Bottom Navigation Bar ───
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  // ═══════════════════════════════════════════════════════
  // WIDGET BUILDERS
  // ═══════════════════════════════════════════════════════

  // 1. Top App Bar
  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: goldColor.withOpacity(0.5)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: goldColor),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          
          // Logo & Name
          Row(
            children: const [
              Icon(Icons.sports_esports, color: goldColor, size: 28),
              SizedBox(width: 8),
              Text(
                'Chessin',
                style: TextStyle(
                  color: goldColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          
          // Settings Button (Logout logic attached here)
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: goldColor.withOpacity(0.5)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: const Icon(Icons.settings, color: goldColor),
              onPressed: _logout,
            ),
          ),
        ],
      ),
    );
  }

  // 2. Profile Header (Avatar, Edit Button, Name, Username)
  Widget _buildProfileHeader() {
    String displayName = _firstNameController.text.isNotEmpty ? _firstNameController.text : 'Alex';
    
    return Center(
      child: Column(
        children: [
          // Avatar with Golden Glow
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: goldColor, width: 2),
              boxShadow: [
                BoxShadow(
                  color: goldColor.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.black,
              child: Icon(Icons.person, size: 70, color: Colors.white54),
            ),
          ),
          const SizedBox(height: 10),
          
          // Edit Profile Button
          GestureDetector(
            onTap: () => _showEditDialog(), // Opens dialog for editing
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: goldColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Edit Profile',
                style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 15),
          
          // Name
          Text(
            displayName,
            style: const TextStyle(color: goldColor, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          
          // Username
          Text(
            '@${AuthManager.username ?? "alex_plays"}',
            style: const TextStyle(color: textMuted, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // 3. Rating & Location Chips
  Widget _buildRatingAndLocation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Rating Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: cardBgColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: goldColor.withOpacity(0.5)),
          ),
          child: Row(
            children: const [
              Icon(Icons.star, color: goldColor, size: 16),
              SizedBox(width: 5),
              Text('Rating 1842', style: TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        // Location Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: cardBgColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: goldColor.withOpacity(0.5)),
          ),
          child: Row(
            children: const [
              Icon(Icons.location_on, color: goldColor, size: 16),
              SizedBox(width: 5),
              Text('United States', style: TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  // 4. Main Stats (Wins, Losses, Draws)
  Widget _buildMainStats() {
    return Row(
      children: [
        _buildBigStatBox('Wins', '127', Icons.emoji_events),
        const SizedBox(width: 10),
        _buildBigStatBox('Losses', '84', Icons.close),
        const SizedBox(width: 10),
        _buildBigStatBox('Draws', '21', Icons.swap_horiz),
      ],
    );
  }

  Widget _buildBigStatBox(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: goldColor.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: goldColor, size: 28),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // 5. Secondary Stats (Win Rate, Best Streak)
  Widget _buildSecondaryStats() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: cardBgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: goldColor.withOpacity(0.3)),
            ),
            child: Row(
              children: const [
                Icon(Icons.percent, color: goldColor, size: 30),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Win Rate', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('56%', style: TextStyle(color: goldColor, fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: cardBgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: goldColor.withOpacity(0.3)),
            ),
            child: Row(
              children: const [
                Icon(Icons.local_fire_department, color: goldColor, size: 30),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Best Streak', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('9', style: TextStyle(color: goldColor, fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  // 6. Rating Progress Chart (Custom Placeholder)
  Widget _buildRatingChart() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          // Custom Painter for the line chart
          SizedBox(
            height: 100,
            width: double.infinity,
            child: CustomPaint(
              painter: RatingChartPainter(goldColor),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Sep', style: TextStyle(color: Colors.white38, fontSize: 10)),
              Text('Oct', style: TextStyle(color: Colors.white38, fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }

  // 7. Achievements
  Widget _buildAchievements() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildAchievementCard(Icons.workspace_premium, 'Grandmaster', 'Top 2%'),
          const SizedBox(width: 10),
          _buildAchievementCard(Icons.extension, 'Puzzle Master', '100 Puzzles Solved'),
          const SizedBox(width: 10),
          _buildAchievementCard(Icons.emoji_events, 'Tournament Winner', 'Blitz GP Champion'),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(IconData icon, String title, String subtitle) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: goldColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: goldColor, size: 35),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: textMuted, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // 8. Recent Games
  Widget _buildRecentGames() {
    return Column(
      children: [
        _buildGameCard('WIN', 'Win vs @KnightRider', 'Classical • 12m ago • +18 Rating', '+18', true),
        const SizedBox(height: 10),
        _buildGameCard('LOSS', 'Loss vs @BishopLine', 'Blitz • 1h ago • -12 Rating', '-12', false),
        const SizedBox(height: 10),
        _buildGameCard('WIN', 'Win vs @RookStar', 'Rapid • Yesterday • +22 Rating', '+22', true),
      ],
    );
  }

  Widget _buildGameCard(String status, String title, String subtitle, String rating, bool isWin) {
    final color = isWin ? Colors.green : Colors.red;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        border: Border.all(color: color.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
            child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 15),
          
          // Game Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),
          
          // Rating Change
          Text(rating, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // 9. Action Buttons (Share & Settings)
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: goldColor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {},
            icon: const Icon(Icons.share, size: 20),
            label: const Text('Share Profile', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F2B1E),
              foregroundColor: goldColor,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: goldColor.withOpacity(0.5)),
              ),
            ),
            onPressed: () => _showEditDialog(),
            icon: const Icon(Icons.settings, size: 20),
            label: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  // ─── Helper: Edit Dialog (To use API functions) ───
  void _showEditDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardBgColor,
          title: const Text('Edit Profile', style: TextStyle(color: goldColor)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField('First Name', _firstNameController),
                _buildTextField('Last Name', _lastNameController),
                _buildTextField('Email', _emailController),
                _buildTextField('Phone', _phoneController),
                _buildTextField('Address', _addressController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: goldColor),
              onPressed: () {
                _updateUser();
                _saveAccount();
                Navigator.pop(context);
              },
              child: const Text('Save', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: hint,
          labelStyle: const TextStyle(color: Colors.white54, fontSize: 12),
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: goldColor.withOpacity(0.3))),
          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: goldColor)),
        ),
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

  // 10. Custom Bottom Navigation Bar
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
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FriendsPage())),
            child: _buildNavItem(Icons.people, 'Friends', false),
          ),
          _buildNavItem(Icons.person, 'Profile', true), // Active
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? goldColor : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? Colors.black : Colors.white54, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.white54,
              fontSize: 10,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Custom Painter for the Rating Chart ───
class RatingChartPainter extends CustomPainter {
  final Color color;
  RatingChartPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = color.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    // Dummy points for the chart
    final points = [
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.2, size.height * 0.4),
      Offset(size.width * 0.4, size.height * 0.6),
      Offset(size.width * 0.6, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.5),
      Offset(size.width, size.height * 0.2),
    ];

    path.moveTo(points[0].dx, points[0].dy);
    fillPath.moveTo(points[0].dx, size.height);
    fillPath.lineTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
      fillPath.lineTo(points[i].dx, points[i].dy);
    }
    
    fillPath.lineTo(points.last.dx, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    // Draw dots
    final dotPaint = Paint()..color = color;
    for (var point in points) {
      canvas.drawCircle(point, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}