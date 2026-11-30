// lib/pages/settings_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/Api/AuthApi.dart';
import 'package:chess_app/pages/login_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color cardBgColor = Color(0xFF0A1711);
  static const Color textMuted = Color(0xFF6B8A76);

  bool _soundEffects = true;
  bool _vibration = true;
  bool _showLegalMoves = true;
  bool _gameInvites = true;
  bool _tournamentAlerts = true;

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
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                children: [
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
                  const SizedBox(width: 15),
                  const Text('Settings', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                  const Spacer(),
                  const Icon(Icons.sports_esports, color: goldColor, size: 28),
                  const SizedBox(width: 8),
                  const Text('Chessin', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Card
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: cardBgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: goldColor.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: goldColor, width: 2),
                            ),
                            child: const CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.black,
                              child: Icon(Icons.person, color: Colors.white54, size: 40),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('Alex', style: TextStyle(color: goldColor, fontSize: 20, fontWeight: FontWeight.bold)),
                                Text('@alex_plays', style: TextStyle(color: textMuted, fontSize: 13)),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: goldColor, size: 14),
                                    SizedBox(width: 4),
                                    Text('1842 Rating', style: TextStyle(color: Colors.white, fontSize: 12)),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              color: goldColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('Edit Profile', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Account Section
                    const Text('Account', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    _buildSettingsTile(icon: Icons.person, title: 'Username', trailing: '@alex_plays'),
                    _buildSettingsTile(icon: Icons.email, title: 'Email', trailing: 'alex@email.com'),
                    _buildSettingsTile(icon: Icons.lock, title: 'Password', trailing: '••••••••'),
                    _buildSettingsTile(icon: Icons.language, title: 'Language', trailing: 'English (US)'),
                    const SizedBox(height: 20),

                    // Game Settings Section
                    const Text('Game Settings', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                      decoration: BoxDecoration(
                        color: cardBgColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.brush, color: goldColor, size: 20),
                          const SizedBox(width: 15),
                          const Expanded(child: Text('Board Theme', style: TextStyle(color: Colors.white, fontSize: 14))),
                          Row(
                            children: [
                              _buildThemeChip('Green', true),
                              const SizedBox(width: 5),
                              _buildThemeChip('Wood', false),
                              const SizedBox(width: 5),
                              _buildThemeChip('Blue', false),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    _buildSettingsTile(icon: Icons.style, title: 'Piece Style', trailing: 'Classic Gold'),
                    const SizedBox(height: 10),
                    _buildSwitchTile(Icons.volume_up, 'Sound Effects', _soundEffects, (val) => setState(() => _soundEffects = val)),
                    _buildSwitchTile(Icons.vibration, 'Vibration', _vibration, (val) => setState(() => _vibration = val)),
                    _buildSwitchTile(Icons.grid_on, 'Show Legal Moves', _showLegalMoves, (val) => setState(() => _showLegalMoves = val)),
                    const SizedBox(height: 20),

                    // Notifications Section
                    const Text('Notifications', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    _buildSwitchTile(Icons.notifications, 'Game Invites', _gameInvites, (val) => setState(() => _gameInvites = val)),
                    _buildSwitchTile(Icons.emoji_events, 'Tournament Alerts', _tournamentAlerts, (val) => setState(() => _tournamentAlerts = val)),
                    const SizedBox(height: 10),
                    _buildSettingsTile(icon: Icons.help_outline, title: 'Help & Support', trailing: ''),
                    const SizedBox(height: 20),

                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade900.withOpacity(0.8),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _logout,
                        icon: const Icon(Icons.logout, size: 20),
                        label: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
    );
  }

  Widget _buildSettingsTile({required IconData icon, required String title, required String trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(icon, color: goldColor, size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14))),
          Text(trailing, style: const TextStyle(color: textMuted, fontSize: 13)),
          const SizedBox(width: 5),
          const Icon(Icons.chevron_right, color: textMuted, size: 20),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(IconData icon, String title, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: SwitchListTile(
        secondary: Icon(icon, color: goldColor, size: 20),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
        value: value,
        onChanged: onChanged,
        activeColor: goldColor,
        inactiveTrackColor: Colors.white12,
      ),
    );
  }

  Widget _buildThemeChip(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? goldColor : Colors.black45,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: isActive ? goldColor : Colors.white24),
      ),
      child: Text(text, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}