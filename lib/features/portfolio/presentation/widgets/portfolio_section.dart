import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({
    super.key,
    this.headingKey,
    required this.number,
    required this.title,
    required this.child,
    this.subtitle,
  });

  final Key? headingKey;
  final String number;
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: number == '01' ? 24 : 36, bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 13,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                number,
                style: const TextStyle(
                  color: AppColors.accent,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                title,
                key: headingKey,
                softWrap: true,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 7),
            Text(
              subtitle!,
              style: const TextStyle(color: AppColors.muted, height: 1.6),
            ),
          ],
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
