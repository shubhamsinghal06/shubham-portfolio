import 'package:flutter/material.dart';
import 'package:shubham_portfolio/widgets/lottie_box.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';

class GothamNavbar extends StatelessWidget {
  final void Function(String section) onNavigate;

  const GothamNavbar({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.gothamNight.withOpacity(0.85),
        border: Border(
          bottom: BorderSide(
            color: AppColors.batYellow.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Bat logo
          Icon(Icons.bathtub_rounded, color: AppColors.batYellow),
          const SizedBox(width: 8),
          Text('SHUBHAM.DEV', style: AppTextStyles.accent()),
          const Spacer(),
          if (!isMobile) ...[
            _NavItem('ABOUT', () => onNavigate('about')),
            _NavItem('SKILLS', () => onNavigate('skills')),
            _NavItem('PROJECTS', () => onNavigate('projects')),
            _NavItem('EXPERIENCE', () => onNavigate('experience')),
            _NavItem('CONTACT', () => onNavigate('contact')),
            const SizedBox(width: 16),
          ],
          IconButton(
            icon: LottieBox(
              assetPath: 'assets/lottie/github.json',
              width: 30,
              height: 30,
            ),
            onPressed: () => launchUrl(Uri.parse(PortfolioData.github)),
            tooltip: 'GitHub',
          ),
          IconButton(
            icon: LottieBox(
              assetPath: 'assets/lottie/linkedin.json',
              width: 30,
              height: 30,
            ),
            onPressed: () => launchUrl(Uri.parse(PortfolioData.linkedin)),
            tooltip: 'LinkedIn',
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavItem(this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.mutedGray,
            fontSize: 13,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
