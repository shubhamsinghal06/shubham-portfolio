import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

class PortfolioSearchEntry {
  const PortfolioSearchEntry({
    required this.title,
    required this.detail,
    required this.section,
    required this.searchableText,
    this.target,
    this.subtarget,
  });

  final String title;
  final String detail;
  final String section;
  final String searchableText;
  final String? target;
  final String? subtarget;
}

class PortfolioSearchIndex {
  static List<PortfolioSearchEntry> get entries {
    final results = <PortfolioSearchEntry>[
      PortfolioSearchEntry(
        title: 'About Shubham',
        detail: 'About · ${PortfolioData.role}',
        section: 'About',
        searchableText: '${PortfolioData.name} ${PortfolioData.alias} ${PortfolioData.role} ${PortfolioData.tagline} ${PortfolioData.bio} ${PortfolioData.location} ${PortfolioData.domains.join(' ')}',
      ),
      PortfolioSearchEntry(
        title: 'Contact details',
        detail: 'Contact · Email, phone, LinkedIn and GitHub',
        section: 'Contact',
        searchableText: '${PortfolioData.email} ${PortfolioData.phone} ${PortfolioData.linkedin} ${PortfolioData.github} ${PortfolioData.location}',
      ),
    ];

    for (final job in PortfolioData.experiences) {
      results.add(PortfolioSearchEntry(
        title: '${job.company} — ${job.role}',
        detail: 'Experience · ${job.period} · ${job.location}',
        section: 'Experience',
        searchableText: '${job.company} ${job.role} ${job.period} ${job.location}',
        target: job.company,
        subtarget: job.role,
      ));
      for (final achievement in job.achievements) {
        results.add(PortfolioSearchEntry(
          title: job.company,
          detail: 'Experience · $achievement',
          section: 'Experience',
          searchableText: '${job.company} ${job.role} $achievement',
          target: job.company,
          subtarget: job.role,
        ));
      }
    }

    for (final recommendation in PortfolioData.recommendations) {
      results.add(PortfolioSearchEntry(
        title: recommendation.name,
        detail: 'Recommendation · ${recommendation.designation} · ${recommendation.context}',
        section: 'Recommendations',
        searchableText: '${recommendation.name} ${recommendation.designation} ${recommendation.date} ${recommendation.context} ${recommendation.text}',
        target: recommendation.name,
      ));
    }

    for (final project in PortfolioData.projects) {
      results.add(PortfolioSearchEntry(
        title: project.name,
        detail: 'Project · ${project.highlight}',
        section: 'Projects',
        searchableText: '${project.name} ${project.description} ${project.highlight} ${project.tags.join(' ')} ${project.links.map((link) => link.label).join(' ') }',
        target: project.name,
      ));
    }

    for (final group in PortfolioData.skills) {
      for (final skill in group.skills) {
        results.add(PortfolioSearchEntry(
          title: skill,
          detail: 'Skill · ${group.title}',
          section: 'Skills',
          searchableText: '$skill ${group.title}',
        ));
      }
      results.add(PortfolioSearchEntry(
        title: group.title,
        detail: 'Skills · ${group.skills.length} skills',
        section: 'Skills',
        searchableText: '${group.title} ${group.skills.join(' ')}',
      ));
    }

    for (final award in PortfolioData.awards) {
      results.add(PortfolioSearchEntry(
        title: award.title,
        detail: 'Recognition · ${award.description}',
        section: 'Recognition',
        searchableText: '${award.title} ${award.description}',
      ));
    }

    for (final education in PortfolioData.education) {
      results.add(PortfolioSearchEntry(
        title: education.degree,
        detail: 'Education · ${education.institution} · ${education.detail}',
        section: 'Education',
        searchableText: '${education.degree} ${education.institution} ${education.detail}',
      ));
    }

    for (final certification in PortfolioData.certifications) {
      results.add(PortfolioSearchEntry(
        title: certification,
        detail: 'Certification',
        section: 'Certifications',
        searchableText: certification,
      ));
    }

    return results;
  }
}

class PortfolioSearchDialog extends StatefulWidget {
  const PortfolioSearchDialog({super.key});

  @override
  State<PortfolioSearchDialog> createState() => _PortfolioSearchDialogState();
}

class _PortfolioSearchDialogState extends State<PortfolioSearchDialog> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final terms = _query.trim().toLowerCase().split(RegExp(r'\s+'))
      ..removeWhere((term) => term.isEmpty);
    final matches = terms.isEmpty
        ? <PortfolioSearchEntry>[]
        : PortfolioSearchIndex.entries.where((entry) {
            final content = '${entry.searchableText} ${entry.title} ${entry.detail}'.toLowerCase();
            return terms.every(content.contains);
          }).take(14).toList();

    return Dialog(
      alignment: Alignment.topCenter,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 70),
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.line),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620, maxHeight: 620),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 10, 12),
              child: Row(
                children: [
                  const Icon(Icons.search_rounded, color: AppColors.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      onChanged: (value) => setState(() => _query = value),
                      onSubmitted: (_) {
                        if (matches.isNotEmpty) Navigator.pop(context, matches.first);
                      },
                      textInputAction: TextInputAction.search,
                      decoration: const InputDecoration(
                        hintText: 'Search projects, skills, experience...',
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close search',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, color: AppColors.muted),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.line),
            Flexible(
              child: _query.trim().isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(28),
                      child: Text(
                        'Search across experience, recommendations, projects, skills and more.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.muted, fontSize: 13),
                      ),
                    )
                  : matches.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(28),
                          child: Text(
                            'No matching results. Try another keyword.',
                            style: TextStyle(color: AppColors.muted, fontSize: 13),
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          itemCount: matches.length,
                          separatorBuilder: (_, __) => const Divider(
                            height: 1,
                            indent: 54,
                            endIndent: 16,
                            color: AppColors.line,
                          ),
                          itemBuilder: (context, index) {
                            final result = matches[index];
                            return ListTile(
                              dense: true,
                              leading: const Icon(
                                Icons.north_east_rounded,
                                size: 17,
                                color: AppColors.accent,
                              ),
                              title: Text(
                                result.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.ink,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                result.detail,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 11,
                                  height: 1.35,
                                ),
                              ),
                              onTap: () => Navigator.pop(context, result),
                            );
                          },
                        ),
            ),
            if (terms.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    Text(
                      '${matches.length} results shown',
                      style: const TextStyle(color: AppColors.muted, fontSize: 10),
                    ),
                    const Spacer(),
                    const Text(
                      'Enter to open first result · Esc to close',
                      style: TextStyle(color: AppColors.muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
