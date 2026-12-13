// lib/WebSocket/WebSocket.dart
import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../at_urls.dart'; // ✅ Sahi relative path
import '../Api/authentication.dart'; // ✅ Sahi relative path

class WebSocket {
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Future<bool>? _connecting;
  bool _reconnectScheduled = false;
  bool _manuallyClosed = false;

  final _messageController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get messages => _messageController.stream;

  // ✅ Connection state — UI isse dekh sakti hai
  bool get isConnected => _channel != null;

  void connect() {
    unawaited(ensureConnected());
  }

  /// Waits for the handshake to finish so callers do not send into a socket
  /// that has only been allocated locally, but is not open yet.
  Future<bool> ensureConnected() {
    if (_channel != null) return Future.value(true);
    if (_connecting != null) return _connecting!;

    _manuallyClosed = false;
    final attempt = _connect();
    _connecting = attempt;
    return attempt.whenComplete(() {
      if (identical(_connecting, attempt)) _connecting = null;
    });
  }

  Future<bool> _connect() async {
    final token = AuthManager.accessToken;
    if (token == null) {
      print("❌ WebSocket connect fail: No token found.");
      return false;
    }

    final wsUrl = ApiUrls.wsChess(token);
    print("🔌 Connecting to: $wsUrl");

    WebSocketChannel? channel;
    try {
      channel = WebSocketChannel.connect(Uri.parse(wsUrl));
      await channel.ready.timeout(const Duration(seconds: 10));
      if (_manuallyClosed) {
        await channel.sink.close();
        return false;
      }

      _channel = channel;
      _reconnectScheduled = false;
      _subscription = channel.stream.listen(
        (message) {
          try {
            _messageController.add(
              Map<String, dynamic>.from(jsonDecode(message) as Map),
            );
          } catch (e) {
            print("❌ Invalid WS message: $e");
          }
        },
        onError: (error) {
          print("❌ WebSocket Error: $error");
          _handleDisconnect(channel!);
        },
        onDone: () {
          print("🔌 WebSocket Closed");
          _handleDisconnect(channel!);
        },
      );
      return true;
    } catch (e) {
      print("❌ Connection Exception: $e");
      if (channel != null) await channel.sink.close();
      _scheduleReconnect();
      return false;
    }
  }

  void _handleDisconnect(WebSocketChannel channel) {
    if (identical(_channel, channel)) {
      _channel = null;
      _subscription = null;
    }
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_manuallyClosed || _reconnectScheduled) return;
    _reconnectScheduled = true;
    print("🔄 Attempting reconnect in 2s...");
    Future.delayed(const Duration(seconds: 2), () {
      _reconnectScheduled = false;
      if (_manuallyClosed || _channel != null) return;
      _channel = null;
      _subscription = null;
      connect();
    });
  }

  void sendMessage(Map<String, dynamic> data) {
    if (_channel != null) {
      try {
        _channel!.sink.add(jsonEncode(data));
        print("📤 Sent: $data");
      } catch (e) {
        print("❌ Send failed: $e");
        _handleDisconnect(_channel!);
      }
    } else {
      print("❌ Cannot send: WebSocket not connected.");
    }
  }

  void findOpponent(String timeControl) => sendMessage({
        'type': 'lobby.find_opponent',
        'payload': {'time_control': timeControl},
      });

  void joinGame(String gameId) => sendMessage({
        'type': 'game.join',
        'payload': {'game_id': gameId},
      });

  void makeMove(
    String gameId,
    int startX,
    int startY,
    int endX,
    int endY, {
    String? promotion,
  }) {
    final move = <String, dynamic>{
      'startX': startX,
      'startY': startY,
      'endX': endX,
      'endY': endY,
    };
    if (promotion != null) move['promotion'] = promotion;
    sendMessage({
      'type': 'game.move',
      'payload': {'game_id': gameId, 'move': move},
    });
  }

  void resignGame(String gameId) => sendMessage({
        'type': 'game.resign',
        'payload': {'game_id': gameId},
      });

  void disconnect() {
    _manuallyClosed = true;
    _reconnectScheduled = false;
    _subscription?.cancel();
    _channel?.sink.close();
    _channel = null;
    _subscription = null;
    print("🔌 Disconnected manually");
  }
}
