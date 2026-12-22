import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class TagChip extends StatelessWidget {
  const TagChip(this.label, {super.key, this.compact = false});
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: compact ? 9 : 11,
      vertical: compact ? 5 : 7,
    ),
    decoration: BoxDecoration(
      color: AppColors.soft,
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: AppColors.muted,
        fontSize: compact ? 10 : 11,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
