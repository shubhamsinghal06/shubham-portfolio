import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  int _expandedIndex = -1;

  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.experiences.asMap().entries.map((entry) {
      final index = entry.key;
      final job = entry.value;
      final isExpanded = _expandedIndex == index;
      final isLast = index == PortfolioData.experiences.length - 1;

      return Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.paper,
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => setState(() {
                _expandedIndex = isExpanded ? -1 : index;
              }),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _CompanyMark(company: job.company),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                job.company,
                                style: const TextStyle(
                                  color: AppColors.ink,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                job.role,
                                style: const TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 220),
                          child: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.muted,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(left: 54),
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 5,
                        runSpacing: 4,
                        children: [
                          _buildCopyableDate(
                            context,
                            job.period.split(' - ').first,
                            'start',
                          ),
                          const Text(
                            ' - ',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                          _buildCopyableDate(
                            context,
                            job.period.split(' - ').last,
                            'end',
                          ),
                          const Text(
                            '·',
                            style: TextStyle(
                              color: AppColors.line,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            job.location,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeInOutCubic,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? Padding(
                              padding: const EdgeInsets.only(top: 13),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Divider(
                                    height: 1,
                                    color: AppColors.line,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      const Expanded(
                                        child: Text(
                                          'KEY CONTRIBUTIONS',
                                          style: TextStyle(
                                            color: AppColors.muted,
                                            fontSize: 9,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.1,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Copy achievements',
                                        onPressed: () =>
                                            _copyAchievements(context, job),
                                        icon: const Icon(
                                          Icons.copy_rounded,
                                          size: 15,
                                        ),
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
                                  ...job.achievements.map(
                                    (item) => Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 8,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                                fontSize: 12,
                                                height: 1.55,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(
                                left: 54,
                                top: 9,
                              ),
                              child: Text(
                                job.achievements.isEmpty
                                    ? ''
                                    : job.achievements.first,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 11,
                                  height: 1.45,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }).toList(),
  );

  Future<void> _copyAchievements(BuildContext context, Experience job) async {
    final paragraph = job.achievements
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .join(' ');
    await Clipboard.setData(ClipboardData(text: paragraph));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Experience achievements copied'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Widget _buildCopyableDate(
    BuildContext context,
    String date,
    String dateType,
  ) {
    final formattedDate = _formatDateForClipboard(date);

    return Tooltip(
      message: 'Tap to copy $formattedDate',
      child: InkWell(
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: formattedDate));
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$dateType date copied: $formattedDate'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Text(
            date,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11,
            ),
          ),
        ),
      ),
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

class _CompanyMark extends StatelessWidget {
  const _CompanyMark({required this.company});

  final String company;

  @override
  Widget build(BuildContext context) {
    final mark = switch (company) {
      'Tide' => 'T',
      'Bread Financial' => 'BF',
      'Cognizant' => 'C',
      'Algoworks' => 'A',
      'iWebServices' => 'iW',
      _ => company.isEmpty ? '?' : company[0].toUpperCase(),
    };

    return Container(
      width: 42,
      height: 42,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: AppColors.line),
      ),
      child: Text(
        mark,
        style: TextStyle(
          color: AppColors.accent,
          fontSize: mark.length > 1 ? 12 : 17,
          fontWeight: FontWeight.w800,
          letterSpacing: mark.length > 1 ? -0.5 : 0,
        ),
      ),
    );
  }
}
