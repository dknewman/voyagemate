import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class GradientPanel extends StatelessWidget {
  const GradientPanel({
    required this.child,
    this.colors = const [AppTokens.deepNavy, AppTokens.ocean],
    super.key,
  });

  final Widget child;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spacing24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(AppTokens.radius32),
        boxShadow: [
          BoxShadow(
            color: AppTokens.deepNavy.withOpacity(0.24),
            blurRadius: 28,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: child,
    );
  }
}
