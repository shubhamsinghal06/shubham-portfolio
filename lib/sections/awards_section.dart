// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shubham_portfolio/widgets/lottie_box.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class AwardsSection extends StatelessWidget {
  const AwardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cols = width > 1000 ? 2 : 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RevealOnScroll(
                child: SectionTitle(
                  index: '05',
                  title: 'THE TROPHY CASE',
                  subtitle: 'Recognition earned in the field.',
                ),
              ),
              const SizedBox(height: 48),

              _AwardGrid(columns: cols, awards: PortfolioData.awards),

              const SizedBox(height: 40),

              RevealOnScroll(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CERTIFICATIONS',
                      style: AppTextStyles.accent().copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: PortfolioData.certifications
                          .map((c) => _CertChip(c))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AwardGrid extends StatelessWidget {
  final int columns;
  final List<Award> awards;
  const _AwardGrid({required this.columns, required this.awards});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < awards.length; i += columns) {
      final slice = awards.sublist(i, (i + columns).clamp(0, awards.length));
      final padded = List<Award?>.from(slice);
      while (padded.length < columns) {
        padded.add(null);
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < padded.length; c++) ...[
                  Expanded(
                    child: padded[c] == null
                        ? const SizedBox()
                        : RevealOnScroll(
                            delay: Duration(milliseconds: ((i + c) % 4) * 80),
                            child: _AwardCard(padded[c]!),
                          ),
                  ),
                  if (c != padded.length - 1) const SizedBox(width: 20),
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

class _AwardCard extends StatefulWidget {
  final Award award;
  const _AwardCard(this.award);

  @override
  State<_AwardCard> createState() => _AwardCardState();
}

class _AwardCardState extends State<_AwardCard> {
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
                : AppColors.batYellow.withOpacity(0.3),
          ),
          gradient: LinearGradient(
            colors: [
              AppColors.batYellow.withOpacity(0.05),
              AppColors.cardSurface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.batYellow.withOpacity(0.25),
                    blurRadius: 24,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.batYellow.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const LottieBox(
                assetPath: 'assets/lottie/award.json',
                width: 30,
                height: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.award.title,
                    style: AppTextStyles.accent().copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.award.description,
                    style: AppTextStyles.muted().copyWith(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CertChip extends StatefulWidget {
  final String label;
  const _CertChip(this.label);

  @override
  State<_CertChip> createState() => _CertChipState();
}

class _CertChipState extends State<_CertChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    // ✅ Cap the whole chip width (icon + gap + text + padding)
    final maxChipWidth = MediaQuery.of(context).size.width < 500
        ? 260.0
        : 360.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxChipWidth),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _hovered
                  ? AppColors.batYellow.withOpacity(0.8)
                  : AppColors.batYellow.withOpacity(0.2),
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.batYellow.withOpacity(0.2),
                      blurRadius: 16,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.verified,
                  size: 14,
                  color: AppColors.batYellow,
                ),
              ),
              const SizedBox(width: 8),
              // ✅ Expanded lets the text use the *remaining* width and wrap
              Expanded(
                child: Text(
                  widget.label,
                  softWrap: true,
                  style: AppTextStyles.muted().copyWith(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
