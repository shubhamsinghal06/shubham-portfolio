import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';
import '../shared/tag_chip.dart';

class CertificationsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: PortfolioData.certifications.map((item) => TagChip(item)).toList(),
  );
}
