import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 24),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [AppTokens.midnight, Color(0xFF071B33)]
              : const [Color(0xFFE9F7F7), AppTokens.pearl],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
