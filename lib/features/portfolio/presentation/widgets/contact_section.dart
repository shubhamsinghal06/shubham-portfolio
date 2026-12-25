import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onOpen});
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(21),
    decoration: BoxDecoration(
      color: AppColors.soft,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Have a product to build or a problem to solve?',
          style: TextStyle(
            color: AppColors.ink,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'I would be happy to connect and talk about mobile engineering, product development or collaboration.',
          style: TextStyle(color: AppColors.muted, height: 1.65, fontSize: 13),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            FilledButton.icon(
              onPressed: () => onOpen('mailto:${PortfolioData.email}'),
              icon: const Icon(Icons.mail_outline, size: 17),
              label: Text(PortfolioData.email),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
              ),
            ),
            OutlinedButton(
              onPressed: () => onOpen(PortfolioData.linkedin),
              child: const Text('LinkedIn'),
            ),
            OutlinedButton(
              onPressed: () => onOpen(PortfolioData.github),
              child: const Text('GitHub'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          children: [
            TextButton(
              onPressed: () => onOpen(
                'tel:${PortfolioData.phone.replaceAll(RegExp(r'[^0-9+]'), '')}',
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.muted,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              child: Text(
                PortfolioData.phone,
                style: const TextStyle(
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.muted,
                ),
              ),
            ),
            const Text(
              '·',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
            Text(
              PortfolioData.location,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        ),
      ],
    ),
  );
}
