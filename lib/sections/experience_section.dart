import 'package:flutter/material.dart';
import 'package:shubham_portfolio/widgets/lottie_box.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: const Color(0xFF0D1220),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RevealOnScroll(
                child: SectionTitle(
                  index: '04',
                  title: 'GOTHAM\'S TIMELINE',
                  subtitle: '8+ years fighting bugs & shipping missions.',
                ),
              ),
              const SizedBox(height: 48),
              ...PortfolioData.experiences.asMap().entries.map((entry) {
                final i = entry.key;
                final exp = entry.value;
                return RevealOnScroll(
                  delay: Duration(milliseconds: i * 100),
                  child: _ExperienceCard(
                    exp,
                    isLast: i == PortfolioData.experiences.length - 1,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final Experience exp;
  final bool isLast;
  const _ExperienceCard(this.exp, {required this.isLast});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line + dot
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: AppColors.batYellow,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.batYellow.withOpacity(0.5),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.batYellow.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardSurface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.batYellow.withOpacity(0.15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isMobile) ...[
                      Text(
                        exp.company,
                        style: AppTextStyles.accent().copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        exp.role,
                        style: AppTextStyles.body().copyWith(fontSize: 14),
                      ),
                    ] else
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              exp.company,
                              style: AppTextStyles.accent().copyWith(
                                fontSize: 18,
                              ),
                            ),
                          ),
                          Text(
                            exp.role,
                            style: AppTextStyles.body().copyWith(fontSize: 14),
                          ),
                        ],
                      ),
                    const SizedBox(height: 6),

                    // ── Period + Location: 2-line stack on narrow, single row on wide ──
                    Builder(
                      builder: (context) {
                        final screenW = MediaQuery.of(context).size.width;
                        final narrow = screenW < 500;

                        Widget periodRow() => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const LottieBox(
                              assetPath: 'assets/lottie/calendar.json',
                              width: 15,
                              height: 15,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                exp.period,
                                style: AppTextStyles.muted(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        );

                        Widget locationRow() => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const LottieBox(
                              assetPath: 'assets/lottie/map-pin.json',
                              width: 15,
                              height: 15,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                exp.location,
                                style: AppTextStyles.muted(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        );

                        if (narrow) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              periodRow(),
                              const SizedBox(height: 4),
                              locationRow(),
                            ],
                          );
                        }

                        return Row(
                          children: [
                            Flexible(child: periodRow()),
                            const SizedBox(width: 16),
                            Flexible(child: locationRow()),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 14),
                    ...exp.achievements.map(
                      (a) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 7),
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: AppColors.batYellow,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                a,
                                style: AppTextStyles.body().copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
