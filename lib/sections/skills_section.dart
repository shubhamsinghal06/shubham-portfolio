import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: const Color(0xFF0D1220),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RevealOnScroll(
                child: SectionTitle(
                  index: '02',
                  title: 'THE UTILITY BELT',
                  subtitle: 'Every gadget a Dark Knight needs.',
                ),
              ),
              const SizedBox(height: 48),
              _ResponsiveGrid(
                width: width,
                children: PortfolioData.skills
                    .asMap()
                    .entries
                    .map(
                      (e) => RevealOnScroll(
                        delay: Duration(milliseconds: (e.key % 6) * 60),
                        child: _SkillCard(e.value),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Lays out children in rows; every child in a row is stretched
/// to the tallest sibling. Rows size to their content (no fixed aspect).
class _ResponsiveGrid extends StatelessWidget {
  final double width;
  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  const _ResponsiveGrid({
    required this.width,
    required this.children,
    this.spacing = 16,
    this.runSpacing = 16,
  });

  int get _columns {
    if (width > 1000) return 3;
    if (width > 640) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final cols = _columns;
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += cols) {
      final slice = children.sublist(i, (i + cols).clamp(0, children.length));
      // Pad the last row so cards keep the same column width
      final padded = List<Widget>.from(slice);
      while (padded.length < cols) {
        padded.add(const Expanded(child: SizedBox()));
      }
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: runSpacing),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < padded.length; c++) ...[
                  Expanded(child: padded[c]),
                  if (c != padded.length - 1) SizedBox(width: spacing),
                ],
              ],
            ),
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

class _SkillCard extends StatefulWidget {
  final SkillGroup group;
  const _SkillCard(this.group);

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hovered
                ? AppColors.batYellow.withOpacity(0.8)
                : AppColors.batYellow.withOpacity(0.15),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.batYellow.withOpacity(0.2),
                    blurRadius: 24,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.group.title,
              style: AppTextStyles.accent().copyWith(fontSize: 15),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.group.skills
                  .map(
                    (s) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.gothamNight,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s,
                        style: AppTextStyles.muted().copyWith(fontSize: 12),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
