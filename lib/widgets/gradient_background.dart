import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;

  const GradientBackground({
    super.key,
    required this.child,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.backgroundGradient,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            left: -80,
            child: _glow(220, AppColors.primary.withOpacity(0.25)),
          ),
          Positioned(
            top: 200,
            right: -100,
            child: _glow(260, AppColors.accent.withOpacity(0.12)),
          ),
          Positioned(
            bottom: -140,
            left: -60,
            child: _glow(280, AppColors.primaryDark.withOpacity(0.20)),
          ),
          child,
        ],
      ),
    );
  }

  Widget _glow(double size, Color color) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withOpacity(0)],
          ),
        ),
      ),
    );
  }
}
