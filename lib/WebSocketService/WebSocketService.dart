// lib/WebSocketService/WebSocketService.dart
import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../at_urls.dart';               // ✅ Sahi relative path
import '../src/Api/authentication.dart'; // ✅ Sahi relative path

class WebSocketService {
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  
  final _messageController = StreamController<dynamic>.broadcast();
  Stream get messages => _messageController.stream;

  void connect() {
    final token = AuthManager.accessToken;
    if (token == null) {
      print("❌ WebSocket connect fail: No token found.");
      return;
    }

    final wsUrl = ApiUrls.baseUrl.replaceFirst('http', 'ws') + '/ws/chess/?token=$token';
    print("🔌 Connecting to: $wsUrl");

    try {
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      _subscription = _channel!.stream.listen(
        (message) {
          print("📩 Received: $message");
          _messageController.add(jsonDecode(message));
        },
        onError: (error) {
          print("❌ WebSocket Error: $error");
        },
        onDone: () {
          print("🔌 WebSocket Closed");
        },
      );
    } catch (e) {
      print("❌ Connection Exception: $e");
    }
  }

  void sendMessage(Map<String, dynamic> data) {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode(data));
      print("📤 Sent: $data");
    } else {
      print("❌ Cannot send: WebSocket not connected.");
    }
  }

  void disconnect() {
    _subscription?.cancel();
    _channel?.sink.close();
    _channel = null;
    print("🔌 Disconnected manually");
  }
}