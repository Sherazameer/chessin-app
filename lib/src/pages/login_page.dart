// lib/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/theme/theme.dart';
import 'package:chess_app/src/Api/AuthApi.dart';
import 'package:chess_app/src/Api/authentication.dart';
import 'package:chess_app/src/WebSocket/WebSocket.dart';
import 'package:chess_app/src/pages/register_page.dart';
import 'package:chess_app/src/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signUserIn() async {
    final username = usernameController.text.trim();
    final password = passwordController.text;
    if (username.isEmpty || password.isEmpty) {
      _showError('Please enter username and password');
      return;
    }
    setState(() => _loading = true);
    try {
      final data = await AuthApi.login(username, password);
      final status = data['_status'] as int? ?? 0;
      if (status == 200 && AuthManager.isAuthenticated) {
        if (!mounted) return;
        context.read<WebSocket>().connect();
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const HomePage()));
      } else {
        _showError(data['detail']?.toString() ??
            data['error']?.toString() ??
            'Login failed');
      }
    } catch (e) {
      _showError('Network error: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red.shade700),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgBottom,
      body: AppTheme.background(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const AppLogo(),
                  const SizedBox(height: 25),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Text('Welcome Back',
                              style: TextStyle(
                                  color: AppTheme.primaryBlue,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const Center(
                          child: Text('Login to continue',
                              style: TextStyle(
                                  color: AppTheme.textMuted, fontSize: 14)),
                        ),
                        const SizedBox(height: 20),
                        const AppLabel('Username'),
                        AppTextField(
                          controller: usernameController,
                          hint: 'Enter your username',
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 14),
                        const AppLabel('Password'),
                        AppPasswordField(controller: passwordController),
                        const SizedBox(height: 22),
                        GradientButton(
                          label: 'Login',
                          isLoading: _loading,
                          onTap: _loading ? null : signUserIn,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const OrDivider(),
                  const SizedBox(height: 18),
                  const GoogleButton(),
                  const SizedBox(height: 25),
                  AuthSwitchRow(
                    question: "Don't have an account? ",
                    actionLabel: 'Sign Up',
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterPage())),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
