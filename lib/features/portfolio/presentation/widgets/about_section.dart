import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';
import '../shared/tag_chip.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        PortfolioData.bio,
        style: const TextStyle(color: AppColors.ink, fontSize: 15, height: 1.85),
      ),
      const SizedBox(height: 24),
      const Text(
        'IMPACT & RECOGNITION',
        style: TextStyle(
          color: AppColors.muted,
          fontSize: 10,
          letterSpacing: 1.4,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 12),
      LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 620 ? 2 : 1;
          final cardWidth = columns == 2
              ? (constraints.maxWidth - 12) / 2
              : constraints.maxWidth;

          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: PortfolioData.impactHighlights
                .map((item) => SizedBox(
                      width: cardWidth,
                      child: _ImpactCard(item: item),
                    ))
                .toList(),
          );
        },
      ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: const [
          _ImpactMetric(value: '50+', label: 'Associates trained in Flutter'),
          _ImpactMetric(value: 'iOS + Android', label: 'SDK engineering'),
        ],
      ),
      const SizedBox(height: 26),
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

class _ImpactCard extends StatelessWidget {
  const _ImpactCard({required this.item});

  final ImpactHighlight item;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: AppColors.paper,
      border: Border.all(color: AppColors.line),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F0E7),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(_iconFor(item.icon), size: 17, color: const Color(0xFF8A7139)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                item.description,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 11,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _ImpactMetric extends StatelessWidget {
  const _ImpactMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: AppColors.soft,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

IconData _iconFor(String name) {
  switch (name) {
    case 'trophy':
      return Icons.emoji_events_outlined;
    case 'verified':
      return Icons.verified_outlined;
    case 'speed':
      return Icons.speed_rounded;
    default:
      return Icons.workspace_premium_outlined;
  }
}

