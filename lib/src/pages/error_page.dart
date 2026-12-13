// lib/pages/error_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/pages/home_page.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  static const Color bgColor = Color(0xFF06130E);
  static const Color goldColor = Color(0xFFE5C76B);
  static const Color textMuted = Color(0xFF6B8A76);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.sports_esports, color: goldColor, size: 30),
                    SizedBox(width: 10),
                    Text('Chessin',
                        style: TextStyle(
                            color: goldColor,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'serif')),
                  ],
                ),
                const SizedBox(height: 50),
                // Broken King Icon (Placeholder)
                const Icon(Icons.broken_image, color: goldColor, size: 120),
                const SizedBox(height: 20),
                const Text('404',
                    style: TextStyle(
                        color: goldColor,
                        fontSize: 80,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.wifi_off, color: textMuted, size: 20),
                    SizedBox(width: 8),
                    Text('No Internet Connection',
                        style: TextStyle(color: textMuted, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 30),
                const Text('Oops! Something Went Wrong',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text(
                    'Check your internet connection or our server is down.\nPlease try again.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: textMuted, fontSize: 14)),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: goldColor,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.refresh, size: 20),
                    label: const Text('Retry',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: goldColor,
                      side: BorderSide(color: goldColor),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const HomePage())),
                    icon: const Icon(Icons.home, size: 20),
                    label: const Text('Go Back Home',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 30),
                const Text('Error Code: 404\nServer Not Found',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: textMuted, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
