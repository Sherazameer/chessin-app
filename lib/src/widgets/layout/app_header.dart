import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onMenuTap;

  const AppHeader({
    super.key,
    this.title = 'Chessin',
    this.trailing,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppTheme.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.6),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (onMenuTap != null)
            IconButton(
              icon:
                  const Icon(Icons.menu, color: AppTheme.primaryBlue, size: 24),
              onPressed: onMenuTap,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          if (onMenuTap != null) const SizedBox(width: 8),
          const Icon(Icons.sports_esports,
              color: AppTheme.primaryBlue, size: 26),
          const SizedBox(width: 6),
          Text(title,
              style: const TextStyle(
                  color: AppTheme.primaryBlue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5)),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
