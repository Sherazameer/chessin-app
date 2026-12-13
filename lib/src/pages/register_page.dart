// lib/pages/register_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/components/my_button.dart';
import 'package:chess_app/src/components/my_textfield.dart';
import 'package:chess_app/src/Api/AuthApi.dart';
import 'package:chess_app/src/Api/authentication.dart';
import 'package:chess_app/src/WebSocket/WebSocket.dart';
import 'package:chess_app/src/pages/login_page.dart';
import 'package:chess_app/src/pages/home_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> signUserUp() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirm = confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty) {
      _showError('Please fill all fields');
      return;
    }
    if (password != confirm) {
      _showError('Passwords do not match');
      return;
    }

    setState(() => _loading = true);

    try {
      final data = await AuthApi.register(name, email, password);
      final status = data['_status'] as int? ?? 0;

      if (status == 201) {
        if (!mounted) return;
        if (AuthManager.isAuthenticated) {
          context.read<WebSocket>().connect();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Account created successfully.'),
              backgroundColor: Colors.green),
        );
      } else {
        final msg = data['error']?.toString() ??
            data['detail']?.toString() ??
            'Registration failed';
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
                          'Create Account',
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
                          'Join the Chessin community',
                          style:
                              TextStyle(color: Color(0xFF6B8A76), fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 20),
                      MyTextField(
                          controller: nameController,
                          hintText: 'Enter your full name',
                          obscureText: false,
                          prefixIcon: Icons.person),
                      MyTextField(
                          controller: emailController,
                          hintText: 'Enter your email',
                          obscureText: false,
                          prefixIcon: Icons.email),
                      MyTextField(
                          controller: passwordController,
                          hintText: 'Enter your password',
                          obscureText: true,
                          prefixIcon: Icons.lock,
                          isPassword: true),
                      MyTextField(
                          controller: confirmPasswordController,
                          hintText: 'Confirm your password',
                          obscureText: true,
                          prefixIcon: Icons.lock,
                          isPassword: true),
                      const SizedBox(height: 10),
                      MyButton(
                          onTap: signUserUp,
                          isLoading: _loading,
                          label: 'Create Account'),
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
                    const Text("Already have an account? ",
                        style: TextStyle(color: Colors.white70)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text('Login',
                          style: TextStyle(
                              color: Color(0xFFE5C76B),
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFFE5C76B))),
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
