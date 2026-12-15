// lib/theme/theme.dart
import 'package:flutter/material.dart';

// ==================== COLORS ====================
class AppTheme {
  static const Color bgTop = Color(0xFF8AB4E8);
  static const Color bgBottom = Color(0xFFC9DCF5);
  static const Color primaryBlue = Color(0xFF1E4E8C);
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color lightBlue = Color(0xFFE8F1FC);
  static const Color borderBlue = Color(0xFFB6D0F0);
  static const Color textDark = Color(0xFF1A365D);
  static const Color textMuted = Color(0xFF5A7BA6);

  // Layout sizes (compact for chess game)
  static const double headerHeight = 56.0;
  static const double footerHeight = 52.0;
  static const double sidebarWidth = 64.0;

  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgTop, bgBottom],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF5FA3F8), Color(0xFF1E5BB8)],
  );

  static const LinearGradient glassCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xCCFFFFFF), Color(0x99E8F1FC)],
  );

  // Decorations
  static List<BoxShadow> glassShadow = [
    BoxShadow(
        color: Colors.white.withOpacity(0.6), blurRadius: 20, spreadRadius: 2),
    BoxShadow(
      color: const Color(0xFF1E4E8C).withOpacity(0.15),
      blurRadius: 25,
      offset: const Offset(0, 10),
    ),
  ];

  static BoxDecoration glassCardDecoration({double radius = 24}) =>
      BoxDecoration(
        gradient: glassCardGradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
        boxShadow: glassShadow,
      );

  static BoxDecoration inputDecoration({double radius = 14}) => BoxDecoration(
        color: lightBlue,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderBlue, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.5),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      );

  static BoxDecoration blueButtonDecoration({double radius = 16}) =>
      BoxDecoration(
        gradient: buttonGradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E5BB8).withOpacity(0.45),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      );

  static BoxDecoration googleButtonDecoration({double radius = 16}) =>
      BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFD0E0F5)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E4E8C).withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      );

  // Background with glow circles
  static Widget background({required Widget child}) => Container(
        decoration: const BoxDecoration(gradient: backgroundGradient),
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -40,
              child: _glowCircle(220, Colors.white.withOpacity(0.25)),
            ),
            Positioned(
              bottom: -80,
              left: -50,
              child: _glowCircle(260, Colors.white.withOpacity(0.18)),
            ),
            child,
          ],
        ),
      );

  static Widget _glowCircle(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withOpacity(0.0)]),
        ),
      );
}

// ==================== REUSABLE WIDGETS ====================

/// Glass card wrapper
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final EdgeInsetsGeometry? margin;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.radius = 24,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: AppTheme.glassCardDecoration(radius: radius),
      child: child,
    );
  }
}

/// App logo (icon + Chessin + tagline)
class AppLogo extends StatelessWidget {
  final double iconSize;
  final double fontSize;
  const AppLogo({super.key, this.iconSize = 70, this.fontSize = 42});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.sports_esports, size: iconSize, color: AppTheme.primaryBlue),
        const SizedBox(height: 6),
        Text('Chessin',
            style: TextStyle(
                color: AppTheme.primaryBlue,
                fontSize: fontSize,
                fontWeight: FontWeight.bold)),
        const Text('Play. Learn. Win.',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 15)),
      ],
    );
  }
}

/// Label above input
class AppLabel extends StatelessWidget {
  final String text;
  const AppLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6, left: 4),
        child: Text(text,
            style: const TextStyle(
                color: AppTheme.textDark, fontWeight: FontWeight.w600)),
      );
}

/// Input field with glass style
class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.inputDecoration(),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(color: AppTheme.textDark),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppTheme.textMuted),
          prefixIcon: Icon(icon, color: AppTheme.primaryBlue),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}

/// Password field (with visibility toggle built-in)
class AppPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  const AppPasswordField(
      {super.key, required this.controller, this.hint = '••••••••'});

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: widget.controller,
      hint: widget.hint,
      icon: Icons.lock_outline,
      obscure: _obscure,
      suffix: IconButton(
        icon: Icon(
            _obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: AppTheme.textMuted),
        onPressed: () => setState(() => _obscure = !_obscure),
      ),
    );
  }
}

/// Gradient blue button (full width)
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final double radius;
  final EdgeInsetsGeometry padding;
  final double fontSize;
  final double? width;

  const GradientButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.radius = 16,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
    this.fontSize = 20,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        padding: padding,
        decoration: AppTheme.blueButtonDecoration(radius: radius),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
              : Text(label,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

/// Outlined glass button
class GlassButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final double radius;

  const GlassButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.radius = 14,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
              color: AppTheme.primaryBlue.withOpacity(0.5), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppTheme.primaryBlue, size: 20),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

/// OR divider
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: Divider(color: AppTheme.textMuted.withOpacity(.4))),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text('OR', style: TextStyle(color: AppTheme.textMuted)),
      ),
      Expanded(child: Divider(color: AppTheme.textMuted.withOpacity(.4))),
    ]);
  }
}

/// Continue with Google button
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: AppTheme.googleButtonDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('lib/images/google.png', height: 22),
          const SizedBox(width: 10),
          const Text('Continue with Google',
              style: TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

/// "Don't have an account? Sign Up" row
class AuthSwitchRow extends StatelessWidget {
  final String question;
  final String actionLabel;
  final VoidCallback onTap;
  const AuthSwitchRow({
    super.key,
    required this.question,
    required this.actionLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(question, style: const TextStyle(color: AppTheme.textDark)),
        GestureDetector(
          onTap: onTap,
          child: Text(actionLabel,
              style: const TextStyle(
                  color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
