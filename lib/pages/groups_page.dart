// lib/pages/groups_page.dart
import 'package:flutter/material.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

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
            // App Bar (Back Button)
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
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Banner
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [const Color(0xFF1A3B2A), cardBgColor],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: goldColor.withOpacity(0.3)),
                      ),
                      child: Column(
                        children: [
                          const Text('♟️', style: TextStyle(fontSize: 40)),
                          const SizedBox(height: 10),
                          const Text('Chess Masters Pakistan', style: TextStyle(color: goldColor, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.lock, color: textMuted, size: 14),
                              const SizedBox(width: 4),
                              const Text('Private Group', style: TextStyle(color: textMuted, fontSize: 11)),
                              const SizedBox(width: 15),
                              const Icon(Icons.people, color: textMuted, size: 14),
                              const SizedBox(width: 4),
                              const Text('12.4K members', style: TextStyle(color: textMuted, fontSize: 11)),
                              const SizedBox(width: 15),
                              const Icon(Icons.shield, color: textMuted, size: 14),
                              const SizedBox(width: 4),
                              const Text('Admin badge', style: TextStyle(color: textMuted, fontSize: 11)),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // Tabs
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildGroupTab('About'),
                        _buildGroupTab('Posts', isActive: true),
                        _buildGroupTab('Members'),
                        _buildGroupTab('Events'),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Admin Tools
                    const Text('Admin Tools', style: TextStyle(color: goldColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildAdminTool(Icons.settings, 'Manage Group'),
                        _buildAdminTool(Icons.person_add, 'Invite'),
                        _buildAdminTool(Icons.edit, 'Create Post'),
                        _buildAdminTool(Icons.check_circle, 'Approve Requests'),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Post Feed
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: cardBgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey,
                                child: Icon(Icons.person, color: Colors.white54),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Sara', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                                  Text('2h ago • Member', style: TextStyle(color: textMuted, fontSize: 10)),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text('Who wants a blitz match tonight? 🔥 Looking for a 5min match, anyone in? Reply below!', style: TextStyle(color: Colors.white, fontSize: 13)),
                          const SizedBox(height: 10),
                          // Post Image Placeholder
                          Container(
                            height: 100,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: goldColor.withOpacity(0.3)),
                            ),
                            child: const Center(child: Icon(Icons.image, color: goldColor)),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              _PostAction(icon: Icons.favorite, label: 'Like 128'),
                              _PostAction(icon: Icons.comment, label: 'Comment 32'),
                              _PostAction(icon: Icons.share, label: 'Share 12'),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Members
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Members', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('See all', style: TextStyle(color: goldColor, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 70,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 6,
                        itemBuilder: (context, index) {
                          if (index == 5) {
                            return Container(
                              width: 60,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: cardBgColor,
                                shape: BoxShape.circle,
                                border: Border.all(color: goldColor.withOpacity(0.3)),
                              ),
                              child: const Center(child: Text('+68', style: TextStyle(color: goldColor, fontWeight: FontWeight.bold))),
                            );
                          }
                          return Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: Stack(
                              children: [
                                const CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.grey,
                                  child: Icon(Icons.person, color: Colors.white54, size: 30),
                                ),
                                if (index == 0)
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 14,
                                      height: 14,
                                      decoration: BoxDecoration(
                                        color: Colors.greenAccent,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: bgColor, width: 2),
                                      ),
                                    ),
                                  )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: goldColor,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 20),
                        label: const Text('Join Group', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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

  Widget _buildGroupTab(String text, {bool isActive = false}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? goldColor : cardBgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isActive ? goldColor : Colors.white24),
        ),
        child: Center(
          child: Text(text, style: TextStyle(color: isActive ? Colors.black : Colors.white70, fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ),
    );
  }

  Widget _buildAdminTool(IconData icon, String label) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: goldColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: goldColor, size: 24),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const _PostAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFE5C76B), size: 18),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}