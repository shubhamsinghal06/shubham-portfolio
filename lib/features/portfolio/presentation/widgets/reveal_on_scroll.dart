import 'package:material_ui/material_ui.dart';
import 'package:visibility_detector/visibility_detector.dart';

class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.id,
    required this.child,
  });

  final String id;
  final Widget child;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey('portfolio-reveal-${widget.id}'),
      onVisibilityChanged: (info) {
        if (!_isVisible && info.visibleFraction > 0.12) {
          setState(() => _isVisible = true);
        }
      },
      child: AnimatedOpacity(
        opacity: _isVisible ? 1 : 0,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        child: AnimatedSlide(
          offset: _isVisible ? Offset.zero : const Offset(0, 0.045),
          duration: const Duration(milliseconds: 550),
          curve: Curves.easeOutCubic,
          child: widget.child,
        ),
      ),
    );
  }
}
