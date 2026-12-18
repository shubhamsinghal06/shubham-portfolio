import 'dart:math';

import 'package:flutter/material.dart';

class RainEffect extends StatefulWidget {
  final int dropCount;
  const RainEffect({super.key, this.dropCount = 80});

  @override
  State<RainEffect> createState() => _RainEffectState();
}

class _RainEffectState extends State<RainEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Drop> _drops;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    final rnd = Random();
    _drops = List.generate(
      widget.dropCount,
      (_) => _Drop(
        x: rnd.nextDouble(),
        y: rnd.nextDouble(),
        speed: 0.3 + rnd.nextDouble() * 0.7,
        length: 8 + rnd.nextDouble() * 18,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          painter: _RainPainter(_drops, _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Drop {
  double x, y, speed, length;
  _Drop({
    required this.x,
    required this.y,
    required this.speed,
    required this.length,
  });
}

class _RainPainter extends CustomPainter {
  final List<_Drop> drops;
  final double t;
  _RainPainter(this.drops, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8B93A7).withOpacity(0.18)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    for (final d in drops) {
      final y = (d.y + t * d.speed) % 1.0;
      final x = d.x * size.width;
      canvas.drawLine(
        Offset(x, y * size.height),
        Offset(x - 2, y * size.height + d.length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RainPainter oldDelegate) => true;
}
