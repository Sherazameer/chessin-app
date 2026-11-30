// lib/main.dart
import 'package:flutter/material.dart';
import 'src/Api/authentication.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart'; // ✅ HomePage yahan se import karo

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthManager.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthManager.isAuthenticated ? const HomePage() : const LoginPage(),
    );
  }
}