// lib/pages/lobby_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:header_pin_view/header_pin_view.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/widgets/layout/app_header.dart';
import 'package:chess_app/src/providers/lobby_provider.dart';
import 'package:chess_app/src/pages/game_board_page.dart';

class LobbyPage extends StatefulWidget {
  const LobbyPage({super.key});

  @override
  State<LobbyPage> createState() => _LobbyPageState();
}

class _LobbyPageState extends State<LobbyPage> {
  LobbyProvider? _lobby;
  bool _isNavigating = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lobby = context.read<LobbyProvider>();
    if (_lobby != lobby) {
      _lobby?.removeListener(_onLobbyChanged);
      _lobby = lobby;
      _lobby!.addListener(_onLobbyChanged);
    }
    _onLobbyChanged();
  }

  void _onLobbyChanged() {
    final lobby = _lobby;
    if (lobby == null || _isNavigating) return;
    if (lobby.state != LobbyState.matched) return;
    if (lobby.activeGameId == null) return;

    _isNavigating = true;
    final gameId = lobby.activeGameId!;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        _isNavigating = false;
        return;
      }
      lobby.reset();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GameBoardPage(gameId: gameId)),
      ).whenComplete(() => _isNavigating = false);
    });
  }

  @override
  void dispose() {
    _lobby?.removeListener(_onLobbyChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LobbyProvider>(
      builder: (context, lobby, _) {
        return Scaffold(
          backgroundColor: AppTheme.bgBottom,
          body: AppTheme.background(
            child: SafeArea(
              bottom: false,
              child: HeaderPinnedView(
                // Pinned header: AppHeader
                sliverPersistentHeader: AppHeader(
                  title: 'Lobby',
                  onMenuTap: () => Navigator.pop(context),
                ),
                sliverPersistentHeaderHeight: AppTheme.headerHeight,
                // Main header: khali
                headerSliverBuilder: const SizedBox.shrink(),
                // Body: scrollable content
                body: _buildBody(context, lobby),
              ),
            ),
          ),
        );
      },
    );
  }

  // ==================== BODY ====================
  Widget _buildBody(BuildContext context, LobbyProvider lobby) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Time controls
          ...['3+0', '5+0', '10+0'].map((tc) {
            final selected = lobby.selectedTimeControl == tc;
            return GestureDetector(
              onTap: () => lobby.selectTimeControl(tc),
              child: GlassCard(
                margin: const EdgeInsets.only(bottom: 12),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                radius: 14,
                child: Row(
                  children: [
                    Icon(Icons.timer_outlined,
                        color: selected
                            ? AppTheme.primaryBlue
                            : AppTheme.textMuted),
                    const SizedBox(width: 12),
                    Text(tc,
                        style: TextStyle(
                            color: selected
                                ? AppTheme.primaryBlue
                                : AppTheme.textDark,
                            fontSize: 16,
                            fontWeight:
                                selected ? FontWeight.bold : FontWeight.w500)),
                    const Spacer(),
                    if (selected)
                      const Icon(Icons.check_circle,
                          color: AppTheme.primaryBlue),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 24),

          // Waiting indicator
          if (lobby.state == LobbyState.waiting)
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: CircularProgressIndicator(color: AppTheme.primaryBlue),
            ),

          // Error message
          if (lobby.errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(lobby.errorMessage!,
                  style: const TextStyle(color: Colors.redAccent)),
            ),

          // Find Opponent button
          GradientButton(
            label: lobby.state == LobbyState.waiting
                ? 'Cancel Search'
                : 'Find Opponent',
            radius: 30,
            fontSize: 16,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            width: null,
            onTap: lobby.state == LobbyState.waiting
                ? lobby.cancelSearch
                : lobby.findOpponent,
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
