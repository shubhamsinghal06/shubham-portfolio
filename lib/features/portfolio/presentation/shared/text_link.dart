import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class TextLink extends StatelessWidget {
  const TextLink(this.label, this.onTap, {super.key});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.muted,
          fontSize: 12,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  );
}
