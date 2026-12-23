import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../shared/text_link.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onNavigate, required this.onOpen});
  final ValueChanged<String> onNavigate;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            CircleAvatar(radius: 4, backgroundColor: AppColors.accent),
            SizedBox(width: 9),
            Text(
              'MOBILE ENGINEERING SPECIALIST',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 11,
                letterSpacing: 1.3,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Text(
          'Hi, I’m Shubham.',
          style: theme.displayMedium?.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w800,
            letterSpacing: -2.3,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Text(
            'I build thoughtful mobile experiences, scalable apps and developer-friendly SDKs.',
            style: theme.headlineSmall?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w500,
              height: 1.35,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            PortfolioData.tagline,
            style: theme.bodyLarge?.copyWith(color: AppColors.muted, height: 1.75),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton(
              onPressed: () => onNavigate('Projects'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text('Explore my work'),
            ),
            OutlinedButton(
              onPressed: () => onNavigate('Contact'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: const BorderSide(color: AppColors.line),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text('Get in touch'),
            ),
            Tooltip(
              message: 'Download resume (PDF)',
              child: OutlinedButton(
                onPressed: () => onOpen(
                  'https://shubhamsinghal06.github.io/shubham-portfolio/resume/Shubham_Singhal_Resume.pdf',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(color: AppColors.line),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  minimumSize: const Size(0, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Icon(
                  Icons.download_rounded,
                  size: 19,
                  semanticLabel: 'Download resume (PDF)',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 18,
          runSpacing: 8,
          children: [
            TextLink('LinkedIn', () => onOpen(PortfolioData.linkedin)),
            TextLink('GitHub', () => onOpen(PortfolioData.github)),
            TextLink('Email', () => onOpen('mailto:${PortfolioData.email}')),
            Text(
              PortfolioData.location,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
