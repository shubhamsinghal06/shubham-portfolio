import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';
import '../shared/tag_chip.dart';

class AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        PortfolioData.bio,
        style: const TextStyle(color: AppColors.ink, fontSize: 15, height: 1.85),
      ),
      const SizedBox(height: 20),
      const Text(
        'DOMAINS',
        style: TextStyle(
          color: AppColors.muted,
          fontSize: 10,
          letterSpacing: 1.4,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 11),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: PortfolioData.domains.map((item) => TagChip(item)).toList(),
      ),
    ],
  );
}
