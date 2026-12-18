import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:visibility_detector/visibility_detector.dart';

class LottieBox extends StatefulWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final bool repeat;
  final BoxFit fit;

  const LottieBox({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.repeat = true,
    this.fit = BoxFit.contain,
  });

  @override
  State<LottieBox> createState() => _LottieBoxState();
}

class _LottieBoxState extends State<LottieBox> {
  bool _visible = false;
  final Key _visibilityKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1 && !_visible) {
          setState(() => _visible = true);
        }
      },
      child: _visible
          ? Lottie.asset(
              widget.assetPath,
              width: widget.width,
              height: widget.height,
              fit: widget.fit,
              repeat: widget.repeat,
              errorBuilder: (_, __, ___) => _fallback(),
            )
          : SizedBox(width: widget.width, height: widget.height),
    );
  }

  Widget _fallback() => SizedBox(
    width: widget.width,
    height: widget.height,
    child: const Center(
      child: Icon(Icons.bathtub_rounded, color: Color(0xFFF5C518)),
    ),
  );
}
