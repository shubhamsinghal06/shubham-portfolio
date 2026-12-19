import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/bat_particles.dart';
import '../widgets/lottie_box.dart';
import '../widgets/rain_effect.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onExplore;

  const HeroSection({super.key, required this.onExplore});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _batController;

  @override
  void initState() {
    super.initState();
    _batController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _batController.dispose();
    super.dispose();
  }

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
          const Positioned.fill(child: RainEffect(dropCount: 60)),
          const Positioned.fill(child: BatParticles(count: 14)),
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
                        onTap: widget.onExplore,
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
          // Flying bat overlay:
          // diagonal bottom-left -> top-right with smooth wave, low opacity
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _batController,
                builder: (context, child) {
                  final t = _batController.value; // 0..1
                  final screenW = MediaQuery.of(context).size.width;
                  final screenH = isMobile ? 700.0 : 820.0;
                  final batHeight = isMobile ? 70.0 : 110.0;

                  // Diagonal travel: start off bottom-left, exit off top-right
                  final startX = -batHeight;
                  final endX = screenW + batHeight;
                  final startY = screenH + batHeight * -5.5;
                  final endY = -batHeight * 3.5;

                  final x = startX + (endX - startX) * t;
                  final y = startY + (endY - startY) * t;

                  // Smooth perpendicular wave along the diagonal path
                  // (perpendicular to the travel direction so it bobs
                  // sideways across the path, not fighting the diagonal).
                  final wave = math.sin(t * math.pi * 2 * 2) * 45;
                  final dx = endX - startX;
                  final dy = endY - startY;
                  final len = math.sqrt(dx * dx + dy * dy);
                  // Unit normal to the path
                  final nx = -dy / len;
                  final ny = dx / len;

                  final batX = x + nx * wave - batHeight / 2;
                  final batY = y + ny * wave - batHeight / 2 - 240;

                  // Fade in/out at edges of the sweep, capped at low opacity
                  final opacity =
                      (math.sin(t * math.pi)).clamp(0.0, 1.0) * 0.35;

                  return Opacity(
                    opacity: opacity,
                    child: Transform.translate(
                      offset: Offset(batX, batY),
                      child: Transform.rotate(
                        angle: 0.45,
                        child: LottieBox(
                          assetPath: 'assets/lottie/bat_morph_white.json',
                          width: batHeight,
                          height: batHeight,
                        ),
                      ),
                    ),
                  );
                },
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
