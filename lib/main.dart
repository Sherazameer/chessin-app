// lib/main.dart
import 'package:flutter/material.dart';
import 'src/Api/authentication.dart';
import 'src/pages/login_page.dart';
import 'src/pages/home_page.dart'; // ✅ HomePage yahan se import karo

// lib/main.dart
import 'package:provider/provider.dart';

import 'src/WebSocket/WebSocket.dart';
import 'src/providers/auth_provider.dart';
import 'src/providers/lobby_provider.dart';
import 'src/pages/lobby_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthManager.init(); // ✅ session restore (app restart pe login rahe)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ✅ Ek hi WebSocket instance poore app me
        Provider<WebSocket>(
          create: (_) {
            final ws = WebSocket();
            if (AuthManager.isAuthenticated) ws.connect();
            return ws;
          },
          dispose: (_, ws) => ws.disconnect(),
        ),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // ✅ LobbyProvider ko shared WS do
        ChangeNotifierProvider(
          create: (ctx) => LobbyProvider(ws: ctx.read<WebSocket>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // ✅ Login state ke hisaab se home decide karo
        home:
            AuthManager.isAuthenticated ? const HomePage() : const LoginPage(),
        routes: {
          '/login': (_) => const LoginPage(),
          '/home': (_) => const HomePage(),
          '/lobby': (_) => const LobbyPage(),
        },
      ),
    );
  }
}
