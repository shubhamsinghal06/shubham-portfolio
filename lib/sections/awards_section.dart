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
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth > 1000 ? 2 : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: cols == 1 ? 3.2 : 2.6,
                    ),
                    itemCount: PortfolioData.awards.length,
                    itemBuilder: (_, i) => RevealOnScroll(
                      delay: Duration(milliseconds: i * 80),
                      child: _AwardCard(PortfolioData.awards[i]),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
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
                          .map(
                            (c) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.cardSurface,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: AppColors.batYellow.withOpacity(0.2),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.verified,
                                    size: 14,
                                    color: AppColors.batYellow,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    c,
                                    style: AppTextStyles.muted().copyWith(
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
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

class _AwardCard extends StatelessWidget {
  final Award award;
  const _AwardCard(this.award);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.batYellow.withOpacity(0.3)),
        gradient: LinearGradient(
          colors: [
            AppColors.batYellow.withOpacity(0.05),
            AppColors.cardSurface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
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
              children: [
                Text(
                  award.title,
                  style: AppTextStyles.accent().copyWith(fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  award.description,
                  style: AppTextStyles.muted().copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
