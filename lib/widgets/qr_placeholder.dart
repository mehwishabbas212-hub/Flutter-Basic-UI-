import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class QrPlaceholder extends StatelessWidget {
  final double size;
  final String seed;

  const QrPlaceholder({
    super.key,
    this.size = 220,
    this.seed = 'crypto-wallet',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.30),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _QrPainter(seed: seed),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  final String seed;
  static const int gridSize = 25;

  _QrPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / gridSize;
    final paint = Paint()..color = const Color(0xFF0B0512);
    final rng = Random(seed.hashCode);

    final pattern = List.generate(
      gridSize,
      (_) => List.generate(gridSize, (_) => rng.nextBool()),
    );

    void clearFinder(int sx, int sy) {
      for (int y = sy; y < sy + 7; y++) {
        for (int x = sx; x < sx + 7; x++) {
          if (x < gridSize && y < gridSize) pattern[y][x] = false;
        }
      }
    }

    clearFinder(0, 0);
    clearFinder(gridSize - 7, 0);
    clearFinder(0, gridSize - 7);

    for (int y = 0; y < gridSize; y++) {
      for (int x = 0; x < gridSize; x++) {
        if (pattern[y][x]) {
          final rect = Rect.fromLTWH(
            x * cell,
            y * cell,
            cell * 0.92,
            cell * 0.92,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, Radius.circular(cell * 0.25)),
            paint,
          );
        }
      }
    }

    void finder(int sx, int sy) {
      final outer = Rect.fromLTWH(sx * cell, sy * cell, cell * 7, cell * 7);
      final inner = Rect.fromLTWH(
        (sx + 1) * cell,
        (sy + 1) * cell,
        cell * 5,
        cell * 5,
      );
      final core = Rect.fromLTWH(
        (sx + 2) * cell,
        (sy + 2) * cell,
        cell * 3,
        cell * 3,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(outer, Radius.circular(cell * 1.4)),
        paint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(inner, Radius.circular(cell * 1.0)),
        Paint()..color = Colors.white,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(core, Radius.circular(cell * 0.6)),
        paint,
      );
    }

    finder(0, 0);
    finder(gridSize - 7, 0);
    finder(0, gridSize - 7);
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) =>
      oldDelegate.seed != seed;
}
