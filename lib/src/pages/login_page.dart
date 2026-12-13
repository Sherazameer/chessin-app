// lib/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/components/my_button.dart';
import 'package:chess_app/src/components/my_textfield.dart';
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
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      } else {
        final msg = data['detail']?.toString() ??
            data['error']?.toString() ??
            'Login failed';
        _showError(msg);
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
      backgroundColor: const Color(0xFF06130E),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Icon(Icons.sports_esports,
                    size: 80, color: Color(0xFFE5C76B)),
                const SizedBox(height: 10),
                const Text(
                  'Chessin',
                  style: TextStyle(
                    color: Color(0xFFF3E5AB),
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'serif',
                    shadows: [Shadow(color: Color(0xFFD4AF37), blurRadius: 25)],
                  ),
                ),
                const Text(
                  'Play. Learn. Win.',
                  style: TextStyle(
                      color: Color(0xFF6B8A76),
                      fontSize: 16,
                      letterSpacing: 1.5),
                ),
                const SizedBox(height: 30),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(vertical: 25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1711).withOpacity(0.9),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                        color: const Color(0xFFE5C76B).withOpacity(0.5),
                        width: 1),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.8),
                          blurRadius: 20,
                          spreadRadius: 5)
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          'Welcome Back',
                          style: TextStyle(
                              color: Color(0xFFF3E5AB),
                              fontSize: 24,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
                        child: Text(
                          'Log in to continue your chess journey',
                          style:
                              TextStyle(color: Color(0xFF6B8A76), fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ✅ Username field updated
                      MyTextField(
                        controller: usernameController,
                        hintText: 'Enter your username',
                        obscureText: false,
                        prefixIcon: Icons.person, // ✅ Icon changed to Person
                      ),
                      MyTextField(
                        controller: passwordController,
                        hintText: 'Enter your password',
                        obscureText: true,
                        prefixIcon: Icons.lock,
                        isPassword: true,
                      ),

                      Padding(
                        padding: const EdgeInsets.only(right: 20.0, top: 5),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                                color: const Color(0xFFE5C76B).withOpacity(0.8),
                                fontSize: 13),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      MyButton(
                          onTap: signUserIn,
                          isLoading: _loading,
                          label: 'Login'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        child: Divider(
                            thickness: 1,
                            color: Colors.white.withOpacity(0.2),
                            indent: 40)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Text('OR',
                          style:
                              TextStyle(color: Colors.white.withOpacity(0.5))),
                    ),
                    Expanded(
                        child: Divider(
                            thickness: 1,
                            color: Colors.white.withOpacity(0.2),
                            endIndent: 40)),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1711).withOpacity(0.8),
                    border: Border.all(
                        color: const Color(0xFFE5C76B).withOpacity(0.5)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('lib/images/google.png', height: 24),
                      const SizedBox(width: 10),
                      const Text('Continue with Google',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? ",
                        style: TextStyle(color: Colors.white70)),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const RegisterPage()));
                      },
                      child: const Text('Sign Up',
                          style: TextStyle(
                              color: Color(0xFFE5C76B),
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
