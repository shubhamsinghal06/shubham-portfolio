import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/bat_particles.dart';
import '../widgets/lottie_box.dart';
import '../widgets/rain_effect.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onExplore;

  const HeroSection({super.key, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 900;

    return SizedBox(
      height: isMobile ? 700 : 820,
      child: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.6),
                radius: 1.2,
                colors: [Color(0xFF1A1F2E), Color(0xFF0A0E1A)],
              ),
            ),
          ),
          // Rain
          const Positioned.fill(child: RainEffect(dropCount: 60)),
          // Bat particles
          const Positioned.fill(child: BatParticles(count: 14)),
          // Bat signal Lottie
          // Positioned(
          //   top: 40,
          //   right: isMobile ? -40 : 40,
          //   child: Opacity(
          //     opacity: 0.35,
          //     child: LottieBox(
          //       assetPath: 'assets/lottie/bat_signal.json',
          //       width: isMobile ? 260 : 460,
          //       height: isMobile ? 260 : 460,
          //     ),
          //   ),
          // ),
          // Content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.batYellow.withOpacity(0.6),
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      PortfolioData.alias,
                      style: AppTextStyles.accent().copyWith(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: 30 * (3.141592653589793 / 180),
                        child: LottieBox(
                          assetPath: 'assets/lottie/bat_morph_white.json',
                          width: isMobile ? 40 : 140,
                          height: isMobile ? 40 : 140,
                        ),
                      ),
                      SizedBox(width: isMobile ? 8 : 16),
                      Flexible(
                        child: Text(
                          PortfolioData.name,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.heroTitle().copyWith(
                            fontSize: isMobile ? 48 : 88,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    PortfolioData.role,
                    style: AppTextStyles.accent().copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 20),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Text(
                      PortfolioData.tagline,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body().copyWith(
                        fontSize: 18,
                        color: AppColors.mutedGray,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      _BatButton(
                        label: 'EXPLORE THE BATCAVE',
                        filled: true,
                        onTap: onExplore,
                      ),
                      _BatButton(
                        label: 'SIGNAL THE BAT',
                        filled: false,
                        onTap: () => launchUrl(
                          Uri.parse('mailto:${PortfolioData.email}'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Scroll indicator
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.batYellow.withOpacity(0.6),
                ),
                Text(
                  'SCROLL',
                  style: AppTextStyles.muted().copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BatButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _BatButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        decoration: BoxDecoration(
          color: filled ? AppColors.batYellow : Colors.transparent,
          border: Border.all(color: AppColors.batYellow, width: 2),
          borderRadius: BorderRadius.circular(6),
          boxShadow: filled
              ? [
                  BoxShadow(
                    color: AppColors.batYellow.withOpacity(0.4),
                    blurRadius: 24,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.accent().copyWith(
            fontSize: 14,
            color: filled ? AppColors.gothamNight : AppColors.batYellow,
          ),
        ),
      ),
    );
  }
}
