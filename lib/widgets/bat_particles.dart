import 'dart:math';

import 'package:flutter/material.dart';

class BatParticles extends StatefulWidget {
  final int count;
  const BatParticles({super.key, this.count = 20});

  @override
  State<BatParticles> createState() => _BatParticlesState();
}

class _BatParticlesState extends State<BatParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Bat> _bats;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
    final rnd = Random();
    _bats = List.generate(
      widget.count,
      (_) => _Bat(
        x: rnd.nextDouble(),
        y: rnd.nextDouble(),
        phase: rnd.nextDouble() * 2 * pi,
        size: 10 + rnd.nextDouble() * 18,
        speed: 0.02 + rnd.nextDouble() * 0.04,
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
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) => CustomPaint(
          painter: _BatPainter(bats: _bats, t: _controller.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _Bat {
  double x, y, phase, size, speed;
  _Bat({
    required this.x,
    required this.y,
    required this.phase,
    required this.size,
    required this.speed,
  });
}

class _BatPainter extends CustomPainter {
  final List<_Bat> bats;
  final double t;

  _BatPainter({required this.bats, required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF1A1F2E);
    for (final b in bats) {
      final y = (b.y + t * b.speed) % 1.0;
      final x = b.x + sin(t * 2 * pi + b.phase) * 0.05;
      final offset = Offset(x * size.width, y * size.height);
      _drawBat(canvas, offset, b.size, paint);
    }
  }

  void _drawBat(Canvas canvas, Offset c, double s, Paint p) {
    final path = Path()
      ..moveTo(c.dx, c.dy - s * 0.2)
      ..quadraticBezierTo(
        c.dx - s * 0.4,
        c.dy - s * 0.4,
        c.dx - s,
        c.dy - s * 0.1,
      )
      ..quadraticBezierTo(c.dx - s * 0.5, c.dy, c.dx - s * 0.7, c.dy + s * 0.3)
      ..quadraticBezierTo(c.dx - s * 0.3, c.dy + s * 0.1, c.dx, c.dy + s * 0.25)
      ..quadraticBezierTo(
        c.dx + s * 0.3,
        c.dy + s * 0.1,
        c.dx + s * 0.7,
        c.dy + s * 0.3,
      )
      ..quadraticBezierTo(c.dx + s * 0.5, c.dy, c.dx + s, c.dy - s * 0.1)
      ..quadraticBezierTo(c.dx + s * 0.4, c.dy - s * 0.4, c.dx, c.dy - s * 0.2)
      ..close();
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _BatPainter oldDelegate) => true;
}
