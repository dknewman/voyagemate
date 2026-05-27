import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(AppTokens.spacing20),
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: padding,
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF0B223B) : Colors.white).withOpacity(0.92),
        borderRadius: BorderRadius.circular(AppTokens.radius24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.08) : Colors.white,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTokens.deepNavy.withOpacity(isDark ? 0.26 : 0.08),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return card;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radius24),
        onTap: onTap,
        child: card,
      ),
    );
  }
}
