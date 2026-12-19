import 'package:flutter/material.dart';
import 'package:shubham_portfolio/widgets/lottie_box.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/section_title.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cols = width > 1000 ? 2 : 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RevealOnScroll(
                child: SectionTitle(
                  index: '03',
                  title: 'THE BATCAVE',
                  subtitle: 'Gadgets, missions & proof of work.',
                ),
              ),
              const SizedBox(height: 48),
              _ProjectGrid(columns: cols, projects: PortfolioData.projects),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectGrid extends StatelessWidget {
  final int columns;
  final List<Project> projects;
  const _ProjectGrid({required this.columns, required this.projects});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += columns) {
      final slice = projects.sublist(
        i,
        (i + columns).clamp(0, projects.length),
      );
      final padded = List<Project?>.from(slice);
      while (padded.length < columns) {
        padded.add(null);
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < padded.length; c++) ...[
                  Expanded(
                    child: padded[c] == null
                        ? const SizedBox()
                        : RevealOnScroll(
                            delay: Duration(milliseconds: ((i + c) % 4) * 80),
                            child: _ProjectCard(padded[c]!),
                          ),
                  ),
                  if (c != padded.length - 1) const SizedBox(width: 24),
                ],
              ],
            ),
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

class _ProjectCard extends StatefulWidget {
  final Project project;
  const _ProjectCard(this.project);

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final hasLink = widget.project.hasLink;

    return MouseRegion(
      cursor: hasLink ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        // Whole card taps the primary link (first link)
        onTap: hasLink
            ? () => launchUrl(
                Uri.parse(widget.project.primaryUrl!),
                mode: LaunchMode.externalApplication,
              )
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered
                  ? AppColors.batYellow.withOpacity(0.9)
                  : AppColors.batYellow.withOpacity(0.15),
              width: _hovered ? 2 : 1,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.batYellow.withOpacity(0.25),
                      blurRadius: 32,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Header row: icon + name + (external arrow on hover) ──
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.batYellow.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const LottieBox(
                      assetPath: 'assets/lottie/code.json',
                      width: 15,
                      height: 15,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.project.name,
                      style: AppTextStyles.accent().copyWith(fontSize: 20),
                    ),
                  ),
                  // Show arrow icon when hovered + has link
                  if (hasLink)
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: _hovered ? 1 : 0,
                      child: Icon(
                        Icons.open_in_new,
                        color: AppColors.batYellow,
                        size: 20,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // ── Highlight badge ──
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.batYellow.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  widget.project.highlight.toUpperCase(),
                  style: AppTextStyles.muted().copyWith(
                    fontSize: 11,
                    color: AppColors.batYellow,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // ── Description ──
              Text(
                widget.project.description,
                style: AppTextStyles.body().copyWith(fontSize: 14),
              ),
              const SizedBox(height: 16),

              // ── Tags ──
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: widget.project.tags
                    .map(
                      (t) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gothamNight,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppColors.batYellow.withOpacity(0.2),
                          ),
                        ),
                        child: Text(
                          t,
                          style: AppTextStyles.muted().copyWith(fontSize: 11),
                        ),
                      ),
                    )
                    .toList(),
              ),

              // ── Link chips (if multiple links exist) ──
              if (widget.project.links.length > 1) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.project.links
                      .map((link) => _LinkChip(link))
                      .toList(),
                ),
              ],

              // ── Single link hint ──
              if (widget.project.links.length == 1) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(Icons.link, size: 14, color: AppColors.batYellow),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        widget.project.links.first.label,
                        style: AppTextStyles.muted().copyWith(
                          fontSize: 12,
                          color: AppColors.batYellow,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LinkChip extends StatelessWidget {
  final ProjectLink link;
  const _LinkChip(this.link);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          launchUrl(Uri.parse(link.url), mode: LaunchMode.externalApplication),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.batYellow.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.batYellow.withOpacity(0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.open_in_new, size: 12, color: AppColors.batYellow),
            const SizedBox(width: 6),
            Text(
              link.label,
              style: AppTextStyles.muted().copyWith(
                fontSize: 12,
                color: AppColors.batYellow,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
