import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => ExperienceSectionState();
}

class ExperienceSectionState extends State<ExperienceSection> {
  Experience? _expandedExperience;

  void openCompany(String company, {String? role}) {
    final index = PortfolioData.experiences.indexWhere(
      (job) => job.company == company && (role == null || job.role == role),
    );
    if (index < 0) return;
    setState(() => _expandedExperience = PortfolioData.experiences[index]);
  }

  List<_CompanyExperienceGroup> _groupExperiences() {
    final groups = <String, List<Experience>>{};
    for (final job in PortfolioData.experiences) {
      groups.putIfAbsent(job.company, () => []).add(job);
    }
    return groups.entries
        .map((entry) => _CompanyExperienceGroup(entry.key, entry.value))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final groups = _groupExperiences();

    return Column(
      children: groups.asMap().entries.map((entry) {
        final index = entry.key;
        final group = entry.value;
        return Padding(
          padding: EdgeInsets.only(bottom: index == groups.length - 1 ? 0 : 12),
          child: _buildCompanyCard(context, group),
        );
      }).toList(),
    );
  }

  Widget _buildCompanyCard(
    BuildContext context,
    _CompanyExperienceGroup group,
  ) {
    // Experience entries are ordered newest first.
    final earliestStart = group.roles.last.period.split(' - ').first;
    final latestEnd = group.roles.first.period.split(' - ').last;
    final isMultiRole = group.roles.length > 1;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _CompanyLogo(
                  logoUrl: PortfolioData.companyLogoUrls[group.company] ??
                      PortfolioData.defaultCompanyLogoUrl,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.company,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 3,
                        children: [
                          _buildCopyableDate(context, earliestStart, 'start'),
                          const Text(
                            ' - ',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                          _buildCopyableDate(context, latestEnd, 'end'),
                        ],
                      ),
                      if (isMultiRole) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${group.roles.length} roles · Career progression',
                          style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...group.roles.asMap().entries.map((entry) {
              final roleIndex = entry.key;
              final job = entry.value;
              final isExpanded = identical(_expandedExperience, job);
              final isLastRole = roleIndex == group.roles.length - 1;

              return Column(
                children: [
                  _buildRole(context, job, isExpanded),
                  if (!isLastRole) ...[
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        top: 9,
                        bottom: 9,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 2,
                            height: 15,
                            decoration: BoxDecoration(
                              color: AppColors.line,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Divider(height: 1, color: AppColors.line),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildRole(BuildContext context, Experience job, bool isExpanded) {
    final dates = job.period.split(' - ');

    return InkWell(
      onTap: () => setState(() {
        _expandedExperience = isExpanded ? null : job;
      }),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Icon(
                    Icons.circle,
                    size: 8,
                    color: isExpanded ? AppColors.accent : AppColors.muted,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.role,
                        style: TextStyle(
                          color: isExpanded ? AppColors.accent : AppColors.ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 3,
                        runSpacing: 3,
                        children: [
                          _buildCopyableDate(context, dates.first, 'start'),
                          const Text(
                            ' - ',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                          _buildCopyableDate(context, dates.last, 'end'),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        job.location,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 30,
                  height: 30,
                  child: IconButton(
                    tooltip: 'Copy achievements',
                    onPressed: () => _copyAchievements(context, job),
                    icon: const Icon(Icons.copy_rounded, size: 14),
                    color: AppColors.accent,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(
                      width: 30,
                      height: 30,
                    ),
                    visualDensity: VisualDensity.standard,
                  ),
                ),
                SizedBox(
                  width: 26,
                  height: 30,
                  child: Center(
                    child: AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.muted,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeInOutCubic,
              alignment: Alignment.topCenter,
              child: isExpanded
                  ? Padding(
                      padding: const EdgeInsets.only(left: 20, top: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(height: 1, color: AppColors.line),
                          const SizedBox(height: 12),
                          const Text(
                            'KEY CONTRIBUTIONS',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 9),
                          ...job.achievements.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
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
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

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
    final parts = date.trim().split(RegExp(r'\s+'));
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

class _CompanyExperienceGroup {
  const _CompanyExperienceGroup(this.company, this.roles);

  final String company;
  final List<Experience> roles;
}

class _CompanyLogo extends StatelessWidget {
  const _CompanyLogo({required this.logoUrl});

  final String logoUrl;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: SizedBox(
      width: 42,
      height: 42,
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (bounds) => const RadialGradient(
          center: Alignment.center,
          radius: 0.78,
          colors: [
            Colors.white,
            Color(0xF2FFFFFF),
            Color(0x00FFFFFF),
          ],
          stops: [0.48, 0.76, 1],
        ).createShader(bounds),
        child: CachedNetworkImage(
          imageUrl: logoUrl,
          fit: BoxFit.contain,
          placeholder: (context, url) => const SizedBox.expand(),
          errorWidget: (context, url, error) => const Center(
            child: Icon(
              Icons.business_rounded,
              color: AppColors.muted,
              size: 20,
            ),
          ),
        ),
      ),
    ),
  );
}
