import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';

class RecommendationsSection extends StatefulWidget {
  const RecommendationsSection({super.key});

  @override
  State<RecommendationsSection> createState() => _RecommendationsSectionState();
}

class _RecommendationsSectionState extends State<RecommendationsSection> {
  final _scrollController = ScrollController();

  static const _recommendations = [
    _Recommendation(
      name: 'Branislav Stojkovic',
      designation: 'Senior Engineering Lead',
      date: 'December 15, 2026',
      context: 'Managed Shubham directly',
      profileUrl: 'https://www.linkedin.com/in/branislav-stojkovic/',
      photoUrl:
          'https://media.licdn.com/dms/image/v2/D4D03AQGXMWFTGUZU9A/profile-displayphoto-scale_100_100/B4DaF3fRu7GUAY-/0/1793006052405?e=1799884800&v=beta&t=o1nx7ZJvn2joibMuKP6sJD6PPq4McNDwdyl3Cd1CLds',
      text:
          'Had a pleasure of working directly with Shubham at Tide. During that time he demonstrated good technical skills and high level of professionalism and team-work. He completed his tasks on time and communicated with the rest of the team effectively. He handled ambiguity well and adapted to change when necessary.',
    ),
    _Recommendation(
      name: 'Eric Narvaez',
      designation: 'Senior Software Engineering Manager - Mobile Build and Support',
      date: 'August 29, 2025',
      context: 'Managed Shubham directly',
      profileUrl: 'https://www.linkedin.com/in/eric-narvaez/',
      photoUrl:
          'https://media.licdn.com/dms/image/v2/C4E03AQGNuhnqcLqk8w/profile-displayphoto-shrink_100_100/profile-displayphoto-shrink_100_100/0/1610840011072?e=1799884800&v=beta&t=cabpg4IsuX9jWV3dnYNreP1ZNBfqN-6-Fd7KsXpToiA',
      text:
          'Shubham was a fantastic asset to the Mobile Software Engineering team while at Bread Financial. He was a team player from day one all the way until a project was completed. His progression within the organization speaks for itself, and he was a "go-to" person for many Software Engineers to get insights on new ideas, integrations, and implementation approaches.\n\n'
          'He is someone who serves for the betterment of the Software Engineering teams, even if it goes beyond a normal workday\'s set of hours. He is focused, driven, and delivers on what he commits to. He takes on new challenges head-first and keeps bigger picture items in mind, such as Architecture and multi-channel impact.\n\n'
          'Shubham can lead a team effectively, with a great culture-building stride in his approach. Any team that he is leading will be well-positioned to be successful in their endeavors.',
    ),
  ];

  void _scroll(bool forward) {
    if (!_scrollController.hasClients) return;
    final distance = MediaQuery.sizeOf(context).width < 650 ? 300.0 : 460.0;
    final target = (_scrollController.offset + (forward ? distance : -distance))
        .clamp(0.0, _scrollController.position.maxScrollExtent);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 650;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!compact)
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _CarouselButton(
                  icon: Icons.arrow_back_rounded,
                  tooltip: 'Previous recommendations',
                  onPressed: () => _scroll(false),
                ),
                const SizedBox(width: 8),
                _CarouselButton(
                  icon: Icons.arrow_forward_rounded,
                  tooltip: 'Next recommendations',
                  onPressed: () => _scroll(true),
                ),
              ],
            ),
          ),
        SizedBox(
          height: 350,
          child: ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: const EdgeInsets.only(top: 4, bottom: 14, right: 8),
            itemCount: _recommendations.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) => SizedBox(
              width: compact ? 300 : 440,
              height: 330,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    child: OverflowBox(
                      alignment: Alignment.topLeft,
                      minHeight: 0,
                      maxHeight: double.infinity,
                      child: SizedBox(
                        width: compact ? 300 : 440,
                        child: _RecommendationCard(
                          recommendation: _recommendations[index],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Recommendations from people I have worked with',
          style: TextStyle(
            color: AppColors.muted.withValues(alpha: 0.9),
            fontSize: 11,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}

class _RecommendationCard extends StatefulWidget {
  const _RecommendationCard({required this.recommendation});

  final _Recommendation recommendation;

  @override
  State<_RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<_RecommendationCard> {
  bool _expanded = false;
  bool _hovered = false;

  Future<void> _openProfile() async {
    final uri = Uri.parse(widget.recommendation.profileUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final recommendation = widget.recommendation;

    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(
                alpha: _expanded ? 0.13 : (_hovered ? 0.09 : 0.055),
              ),
              blurRadius: _expanded ? 28 : (_hovered ? 20 : 14),
              offset: Offset(0, _expanded ? 12 : (_hovered ? 8 : 5)),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: _openProfile,
                borderRadius: BorderRadius.circular(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipOval(
                      child: Image.network(
                        recommendation.photoUrl,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 48,
                          height: 48,
                          color: AppColors.soft,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.person_outline_rounded,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recommendation.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            recommendation.designation,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 10.5,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.open_in_new_rounded,
                      size: 14,
                      color: AppColors.muted,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '${recommendation.date} · ${recommendation.context}',
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: AppColors.line),
              const SizedBox(height: 12),
              AnimatedSize(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeInOutCubic,
                alignment: Alignment.topCenter,
                child: Text(
                  recommendation.text,
                  maxLines: _expanded ? null : 5,
                  overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 12,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _expanded ? 'Read less' : 'Read more',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CarouselButton extends StatelessWidget {
  const _CarouselButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 17),
      color: AppColors.ink,
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppColors.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        minimumSize: const Size(34, 34),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class _Recommendation {
  const _Recommendation({
    required this.name,
    required this.designation,
    required this.date,
    required this.context,
    required this.profileUrl,
    required this.photoUrl,
    required this.text,
  });

  final String name;
  final String designation;
  final String date;
  final String context;
  final String profileUrl;
  final String photoUrl;
  final String text;
}
