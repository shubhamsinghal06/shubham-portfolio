import 'package:flutter/material.dart';

class CustomCursor extends StatefulWidget {
  final Widget child;
  const CustomCursor({super.key, required this.child});

  @override
  State<CustomCursor> createState() => _CustomCursorState();
}

class _CustomCursorState extends State<CustomCursor> {
  Offset _pos = Offset.zero;
  Offset _trail = Offset.zero;
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (e) {
        setState(() {
          _pos = e.position;
          _trail = Offset.lerp(_trail, _pos, 0.15) ?? _pos;
        });
      },
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: Stack(
        children: [
          widget.child,
          if (_hovering)
            Positioned(
              left: _trail.dx - 12,
              top: _trail.dy - 12,
              child: IgnorePointer(
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFF5C518).withOpacity(0.25),
                    border: Border.all(
                      color: const Color(0xFFF5C518).withOpacity(0.8),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFF5C518).withOpacity(0.6),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
