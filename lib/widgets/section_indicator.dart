import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionIndicator extends StatefulWidget {
  final List<String> labels;
  final int currentIndex;
  final void Function(int) onTap;

  const SectionIndicator({
    super.key,
    required this.labels,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<SectionIndicator> createState() => _SectionIndicatorState();
}

class _SectionIndicatorState extends State<SectionIndicator> {
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(widget.labels.length, (i) {
        final active = i == widget.currentIndex;
        final hovered = i == _hoveredIndex;

        return MouseRegion(
          onEnter: (_) => setState(() => _hoveredIndex = i),
          onExit: (_) => setState(() => _hoveredIndex = null),
          child: GestureDetector(
            onTap: () => widget.onTap(i),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Label (slides in on hover) ──
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: hovered || active ? 1.0 : 0.0,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 200),
                      offset: hovered || active
                          ? Offset.zero
                          : const Offset(0.15, 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gothamNight.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppColors.batYellow.withOpacity(0.4),
                          ),
                        ),
                        child: Text(
                          widget.labels[i].toUpperCase(),
                          style: AppTextStyles.muted().copyWith(
                            fontSize: 10,
                            letterSpacing: 1.5,
                            color: active
                                ? AppColors.batYellow
                                : AppColors.softWhite,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // ── Dot ──
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: active ? 14 : 8,
                    height: active ? 14 : 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active
                          ? AppColors.batYellow
                          : AppColors.batYellow.withOpacity(0.3),
                      boxShadow: active
                          ? [
                              BoxShadow(
                                color: AppColors.batYellow.withOpacity(0.6),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
