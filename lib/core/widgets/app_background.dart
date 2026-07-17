import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colors.background,
            colors.background,
            colors.surfaceLight.withValues(alpha: 0.36),
          ],
        ),
      ),
      child: child,
    );
  }
}
