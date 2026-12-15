// lib/theme/Sidebar.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

/// App Sidebar - compact vertical menu
class AppSidebar extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onClose;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppSidebar({
    super.key,
    required this.isOpen,
    required this.onClose,
    this.currentIndex = 0,
    required this.onTap,
  });

  static const _items = [
    (Icons.home, 'Home'),
    (Icons.emoji_events, 'Tournaments'),
    (Icons.people, 'Friends'),
    (Icons.person, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      left: isOpen ? 0 : -AppTheme.sidebarWidth,
      top: topPadding, // status bar ke neeche
      bottom: 0,
      width: AppTheme.sidebarWidth,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          border: Border(
            right: BorderSide(
              color: Colors.white.withOpacity(0.6),
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryBlue.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: SafeArea(
          top: false, // top already handled by AnimatedPositioned
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Close button
              IconButton(
                icon: const Icon(Icons.chevron_left,
                    color: AppTheme.primaryBlue, size: 22),
                onPressed: onClose,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 8),
              // Menu items
              ...List.generate(_items.length, (i) {
                final active = i == currentIndex;
                return GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    color: active
                        ? AppTheme.primaryBlue.withOpacity(0.1)
                        : Colors.transparent,
                    child: Column(
                      children: [
                        Icon(_items[i].$1,
                            color: active
                                ? AppTheme.primaryBlue
                                : AppTheme.textMuted,
                            size: 22),
                        const SizedBox(height: 4),
                        Text(
                          _items[i].$2,
                          style: TextStyle(
                            color: active
                                ? AppTheme.primaryBlue
                                : AppTheme.textMuted,
                            fontSize: 8,
                            fontWeight:
                                active ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
