import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/lottie_box.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: const Color(0xFF0D1220),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              RevealOnScroll(
                child: SectionTitle(
                  index: '06',
                  title: 'SIGNAL THE BAT',
                  subtitle: 'Have a mission? Light up the sky.',
                ),
              ),
              // RevealOnScroll(
              //   child: LottieBox(
              //     assetPath: 'assets/lottie/bat_power.json',
              //     width: 300,
              //     height: 300,
              //   ),
              // ),
              const SizedBox(height: 15.0),
              RevealOnScroll(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    _ContactTile(
                      icon: 'mail',
                      label: 'EMAIL',
                      value: PortfolioData.email,
                      url: 'mailto:${PortfolioData.email}',
                    ),
                    _ContactTile(
                      icon: 'phone',
                      label: 'PHONE',
                      value: PortfolioData.phone,
                      url: 'tel:${PortfolioData.phone}',
                    ),
                    _ContactTile(
                      icon: 'linkedin',
                      label: 'LINKEDIN',
                      value: 'in/shubhamsinghal06',
                      url: PortfolioData.linkedin,
                    ),
                    _ContactTile(
                      icon: 'github',
                      label: 'GITHUB',
                      value: 'shubhamsinghal06',
                      url: PortfolioData.github,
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

class _ContactTile extends StatefulWidget {
  final String icon;
  final String label;
  final String value;
  final String url;
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
  });

  @override
  State<_ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<_ContactTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: InkWell(
        onTap: () => launchUrl(Uri.parse(widget.url)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 260,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered
                  ? AppColors.batYellow
                  : AppColors.batYellow.withOpacity(0.2),
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.batYellow.withOpacity(0.3),
                      blurRadius: 20,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              LottieBox(
                assetPath: 'assets/lottie/${widget.icon}.json',
                width: 30,
                height: 30,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label,
                      style: AppTextStyles.muted().copyWith(
                        fontSize: 11,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.value,
                      style: AppTextStyles.body().copyWith(fontSize: 14),
                      overflow: TextOverflow.ellipsis,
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
