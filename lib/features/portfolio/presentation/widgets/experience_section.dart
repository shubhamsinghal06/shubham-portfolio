import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.experiences.asMap().entries.map((entry) {
      final index = entry.key;
      final job = entry.value;
      final isLast = index == PortfolioData.experiences.length - 1;

      return Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 25),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final timelineTop = constraints.maxWidth < 600 ? 16.0 : 7.0;

            return IntrinsicHeight(
              child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 18,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 4,
                      top: timelineTop,
                      bottom: isLast ? null : -25,
                      child: Container(
                        width: 1.5,
                        height: isLast ? 18 : null,
                        color: AppColors.line,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: timelineTop,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.paper,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            job.role,
                            style: const TextStyle(
                              color: AppColors.ink,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Copy achievements',
                          onPressed: () async {
                            final paragraph = job.achievements
                                .map((item) => item.trim())
                                .where((item) => item.isNotEmpty)
                                .join('. ');
                            await Clipboard.setData(
                              ClipboardData(text: paragraph),
                            );
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Experience achievements copied',
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          color: AppColors.accent,
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 2,
                      children: [
                        _buildCopyableDate(context, job.period.split(' - ').first, 'start'),
                        const Text(
                          ' - ',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                          ),
                        ),
                        _buildCopyableDate(context, job.period.split(' - ').last, 'end'),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${job.company} · ${job.location}',
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...job.achievements.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 1),
                              child: Text(
                                '•',
                                style: TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                item,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 13,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ],
            ),
          );
          },
        ),
      );
    }).toList(),
  );

  Widget _buildCopyableDate(
    BuildContext context,
    String date,
    String dateType,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          date,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 12,
          ),
        ),
        IconButton(
          tooltip: 'Copy $dateType date as DD/MM/YYYY',
          onPressed: () async {
            final formattedDate = _formatDateForClipboard(date);
            await Clipboard.setData(ClipboardData(text: formattedDate));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$dateType date copied: $formattedDate'),
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          },
          icon: const Icon(Icons.copy_rounded, size: 12),
          color: AppColors.muted,
          padding: const EdgeInsets.symmetric(horizontal: 3),
          constraints: const BoxConstraints(
            minWidth: 22,
            minHeight: 22,
          ),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }

  String _formatDateForClipboard(String date) {
    final parts = date.trim().split(RegExp(r'\\s+'));
    if (parts.length != 3) return date;

    const months = {
      'Jan': '01',
      'Feb': '02',
      'Mar': '03',
      'Apr': '04',
      'May': '05',
      'Jun': '06',
      'Jul': '07',
      'Aug': '08',
      'Sep': '09',
      'Oct': '10',
      'Nov': '11',
      'Dec': '12',
    };

    final month = months[parts[1]];
    if (month == null) return date;
    return '${parts[0].padLeft(2, '0')}/$month/${parts[2]}';
  }
}
