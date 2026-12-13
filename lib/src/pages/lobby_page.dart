import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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

    // ✅ FIX: reset pehle (re-entrancy avoid), navigation baad mein
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        _isNavigating = false;
        return;
      }
      lobby.reset();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GameBoardPage(gameId: gameId)),
      ).whenComplete(() {
        _isNavigating = false;
      });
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
          backgroundColor: const Color(0xFF06130E),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title:
                const Text('Lobby', style: TextStyle(color: Color(0xFFE5C76B))),
          ),
          body: Column(
            children: [
              ...['3+0', '5+0', '10+0'].map((tc) => ListTile(
                    title:
                        Text(tc, style: const TextStyle(color: Colors.white)),
                    trailing: lobby.selectedTimeControl == tc
                        ? const Icon(Icons.check, color: Color(0xFFE5C76B))
                        : null,
                    onTap: () => lobby.selectTimeControl(tc),
                  )),
              const Spacer(),
              if (lobby.state == LobbyState.waiting)
                const CircularProgressIndicator(color: Color(0xFFE5C76B)),
              if (lobby.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(lobby.errorMessage!,
                      style: const TextStyle(color: Colors.red)),
                ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5C76B),
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                onPressed: lobby.state == LobbyState.waiting
                    ? lobby.cancelSearch
                    : lobby.findOpponent,
                child: Text(lobby.state == LobbyState.waiting
                    ? 'Cancel Search'
                    : 'Find Opponent'),
              ),
              const Spacer(),
            ],
          ),
        );
      },
    );
  }
}
