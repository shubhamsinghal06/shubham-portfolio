import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/lottie_box.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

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
                  index: '01',
                  title: 'WHO IS THE DARK KNIGHT?',
                  subtitle: 'The man behind the mask.',
                ),
              ),
              const SizedBox(height: 48),
              isMobile
                  ? Column(
                      children: [
                        _bioCard(),
                        const SizedBox(height: 32),
                        _lottieCard(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _bioCard()),
                        const SizedBox(width: 40),
                        Expanded(flex: 2, child: _lottieCard()),
                      ],
                    ),
              const SizedBox(height: 48),
              RevealOnScroll(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: PortfolioData.domains
                      .map((d) => _DomainChip(d))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bioCard() {
    return RevealOnScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            PortfolioData.bio,
            style: AppTextStyles.body().copyWith(fontSize: 17, height: 1.8),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.batYellow, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  PortfolioData.location,
                  style: AppTextStyles.muted(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _lottieCard() {
    return RevealOnScroll(
      delay: const Duration(milliseconds: 200),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.batYellow.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            LottieBox(
              assetPath: 'assets/lottie/bat_morph_yellow.json',
              width: 220,
              height: 220,
            ),
            const SizedBox(height: 16),
            Text(
              '"I AM VENGEANCE. I AM THE NIGHT."',
              textAlign: TextAlign.center,
              style: AppTextStyles.accent().copyWith(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _DomainChip extends StatelessWidget {
  final String label;
  const _DomainChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.batYellow.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.batYellow,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              label,
              style: AppTextStyles.body().copyWith(fontSize: 14),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
