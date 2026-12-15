// lib/pages/error_page.dart
import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/pages/home_page.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgBottom,
      body: AppTheme.background(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.sports_esports,
                          color: AppTheme.primaryBlue, size: 30),
                      SizedBox(width: 10),
                      Text('Chessin',
                          style: TextStyle(
                              color: AppTheme.primaryBlue,
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 50),
                  const Icon(Icons.broken_image,
                      color: AppTheme.primaryBlue, size: 120),
                  const SizedBox(height: 20),
                  const Text('404',
                      style: TextStyle(
                          color: AppTheme.primaryBlue,
                          fontSize: 80,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.wifi_off, color: AppTheme.textMuted, size: 20),
                      SizedBox(width: 8),
                      Text('No Internet Connection',
                          style: TextStyle(
                              color: AppTheme.textMuted, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text('Oops! Something Went Wrong',
                      style: TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text(
                      'Check your internet connection or our server is down.\nPlease try again.',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(color: AppTheme.textMuted, fontSize: 14)),
                  const SizedBox(height: 30),

                  // ✅ Retry - reusable GradientButton
                  GradientButton(
                    label: 'Retry',
                    radius: 14,
                    fontSize: 16,
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 15),

                  // ✅ Go Back Home - reusable GlassButton
                  GlassButton(
                    icon: Icons.home,
                    label: 'Go Back Home',
                    onTap: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const HomePage())),
                  ),

                  const SizedBox(height: 30),
                  const Text('Error Code: 404\nServer Not Found',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
