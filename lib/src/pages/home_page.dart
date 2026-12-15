import 'package:flutter/material.dart';
import 'package:header_pin_view/header_pin_view.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/widgets/layout/app_header.dart';
import 'package:chess_app/src/widgets/layout/app_sidebar.dart';
import 'package:chess_app/src/widgets/layout/app_section.dart';
import 'package:chess_app/src/widgets/layout/app_footer.dart';
import 'package:chess_app/src/pages/lobby_page.dart';
import 'package:chess_app/src/widgets/home/arena_card.dart';
import 'package:chess_app/src/widgets/home/stats_row.dart';
import 'package:chess_app/src/widgets/home/ranking_card.dart';
import 'package:chess_app/src/widgets/home/live_tournament_card.dart';
import 'package:chess_app/src/widgets/home/daily_puzzle_card.dart';
import 'package:chess_app/src/widgets/home/friends_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _sidebarOpen = false;
  int _navIndex = 0;

  void _toggleSidebar() => setState(() => _sidebarOpen = !_sidebarOpen);

  void _onNavTap(int i) => setState(() {
        _navIndex = i;
        _sidebarOpen = false;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgBottom,
      body: AppTheme.background(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SafeArea(
                    bottom: false,
                    child: HeaderPinnedView(
                      sliverPersistentHeader: AppHeader(
                        onMenuTap: _toggleSidebar,
                      ),
                      sliverPersistentHeaderHeight: AppTheme.headerHeight,
                      headerSliverBuilder: const SizedBox.shrink(),
                      body: _buildBody(),
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: AppFooter(
                    currentIndex: _navIndex,
                    onTap: _onNavTap,
                  ),
                ),
              ],
            ),
            AppSidebar(
              isOpen: _sidebarOpen,
              onClose: () => setState(() => _sidebarOpen = false),
              currentIndex: _navIndex,
              onTap: _onNavTap,
            ),
            if (_sidebarOpen)
              GestureDetector(
                onTap: () => setState(() => _sidebarOpen = false),
                child: Container(color: Colors.black.withOpacity(0.25)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ArenaCard(
            onPlayTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LobbyPage()),
            ),
          ),
          const SizedBox(height: 14),
          const StatsRow(),
          const SizedBox(height: 14),
          const RankingCard(),
          const SizedBox(height: 14),
          const LiveTournamentCard(),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Daily Puzzle'),
          const SizedBox(height: 8),
          const DailyPuzzleCard(),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Friends Online'),
          const SizedBox(height: 10),
          const FriendsList(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
