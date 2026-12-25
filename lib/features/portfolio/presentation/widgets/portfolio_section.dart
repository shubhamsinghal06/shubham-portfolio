import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({
    super.key,
    this.headingKey,
    this.onHeadingTap,
    required this.number,
    required this.title,
    required this.child,
    this.subtitle,
  });

  final Key? headingKey;
  final VoidCallback? onHeadingTap;
  final String number;
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),
          Divider(
            key: headingKey,
            height: 1,
            thickness: 1,
            color: AppColors.line,
          ),
          const SizedBox(height: 28),
          InkWell(
            onTap: onHeadingTap,
            borderRadius: BorderRadius.circular(7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.line, width: 1),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  "★",
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  title,
                  softWrap: true,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
              ),
              ],
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 7),
            Text(
              subtitle!,
              style: const TextStyle(color: AppColors.muted, height: 1.6),
            ),
          ],
          const SizedBox(height: 16),
          RepaintBoundary(child: child),
        ],
      ),
    );
  }
}
