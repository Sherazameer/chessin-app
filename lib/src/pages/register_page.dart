// lib/pages/register_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chess_app/src/theme/theme.dart';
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
              context, MaterialPageRoute(builder: (_) => const HomePage()));
        } else {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => const LoginPage()));
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Account created successfully.'),
            backgroundColor: Colors.green));
      } else {
        _showError(data['error']?.toString() ??
            data['detail']?.toString() ??
            'Registration failed');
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
                          child: Text('Create Account',
                              style: TextStyle(
                                  color: AppTheme.primaryBlue,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const Center(
                          child: Text('Join Chessin to start playing.',
                              style: TextStyle(
                                  color: AppTheme.textMuted, fontSize: 14)),
                        ),
                        const SizedBox(height: 20),
                        const AppLabel('Full Name'),
                        AppTextField(
                          controller: nameController,
                          hint: 'Your full name',
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 12),
                        const AppLabel('Email'),
                        AppTextField(
                          controller: emailController,
                          hint: 'you@email.com',
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 12),
                        const AppLabel('Password'),
                        AppPasswordField(controller: passwordController),
                        const SizedBox(height: 12),
                        const AppLabel('Confirm Password'),
                        AppPasswordField(controller: confirmPasswordController),
                        const SizedBox(height: 22),
                        GradientButton(
                          label: 'Create Account',
                          isLoading: _loading,
                          onTap: _loading ? null : signUserUp,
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
                    question: "Already have an account? ",
                    actionLabel: 'Login',
                    onTap: () => Navigator.pop(context),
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
