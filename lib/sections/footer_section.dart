import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.batYellow.withOpacity(0.15)),
        ),
      ),
      child: Center(
        child: Column(
          children: [
            Text(
              '"I AM VENGEANCE. I AM THE NIGHT. I AM ${PortfolioData.name}."',
              textAlign: TextAlign.center,
              style: AppTextStyles.accent().copyWith(fontSize: 14),
            ),
            const SizedBox(height: 12),
            Text(
              '© ${DateTime.now().year} ${PortfolioData.name} · Built with Flutter 🦇',
              style: AppTextStyles.muted().copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
