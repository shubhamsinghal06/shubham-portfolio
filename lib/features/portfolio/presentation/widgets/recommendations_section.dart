import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../domain/entities/portfolio_entities.dart';

class RecommendationsSection extends StatefulWidget {
  const RecommendationsSection({
    super.key,
    required this.pageScrollController,
    required this.onRegisterCollapse,
  });

  final ScrollController pageScrollController;
  final ValueChanged<VoidCallback?> onRegisterCollapse;

  @override
  State<RecommendationsSection> createState() => _RecommendationsSectionState();
}

class _RecommendationsSectionState extends State<RecommendationsSection> {
  final _scrollController = ScrollController();
  VoidCallback? _collapseExpandedCard;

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
            itemCount: PortfolioData.recommendations.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) => SizedBox(
              width: compact ? 300 : 440,
              child: Align(
                alignment: Alignment.topLeft,
                heightFactor: 1,
                child: _RecommendationCard(
                  recommendation: PortfolioData.recommendations[index],
                  width: compact ? 300 : 440,
                  pageScrollController: widget.pageScrollController,
                  carouselScrollController: _scrollController,
                  onExpand: (collapse) {
                    _collapseExpandedCard = collapse;
                    widget.onRegisterCollapse(collapse);
                  },
                  onCollapse: () {
                    _collapseExpandedCard = null;
                    widget.onRegisterCollapse(null);
                  },
                ),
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
  const _RecommendationCard({
    required this.recommendation,
    required this.width,
    required this.pageScrollController,
    required this.carouselScrollController,
    required this.onExpand,
    required this.onCollapse,
  });

  final Recommendation recommendation;
  final double width;
  final ScrollController pageScrollController;
  final ScrollController carouselScrollController;
  final ValueChanged<VoidCallback> onExpand;
  final VoidCallback onCollapse;

  @override
  State<_RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<_RecommendationCard> {
  final _overlayController = OverlayPortalController();
  final _layerLink = LayerLink();
  bool _hovered = false;

  Future<void> _openProfile() async {
    final uri = Uri.parse(widget.recommendation.profileUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _expand() {
    widget.onExpand(_collapse);
    _overlayController.show();
  }

  void _collapse() {
    _overlayController.hide();
    widget.onCollapse();
  }

  @override
  Widget build(BuildContext context) {
    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: (context) => CompositedTransformFollower(
        link: _layerLink,
        showWhenUnlinked: false,
        targetAnchor: Alignment.topLeft,
        followerAnchor: Alignment.topLeft,
        child: Align(
          alignment: Alignment.topLeft,
          widthFactor: 1,
          heightFactor: 1,
          child: SizedBox(
            width: widget.width,
            child: GestureDetector(
              // The expanded card lives in an overlay, so the page's
              // SingleChildScrollView cannot receive vertical drag gestures.
              // Forward those drags to the page while preserving button taps.
              behavior: HitTestBehavior.translucent,
              onVerticalDragUpdate: (details) {
                final controller = widget.pageScrollController;
                if (controller.hasClients) {
                  controller.position.pointerScroll(-details.delta.dy);
                }
              },
              onHorizontalDragUpdate: (details) {
                final controller = widget.carouselScrollController;
                if (controller.hasClients) {
                  controller.position.pointerScroll(-details.delta.dx);
                }
              },
              onHorizontalDragEnd: (_) => _collapse(),
              child: _buildCard(expanded: true),
            ),
          ),
        ),
      ),
      child: CompositedTransformTarget(
        link: _layerLink,
        child: _buildCard(expanded: false),
      ),
    );
  }

  Widget _buildCard({required bool expanded}) {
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
                alpha: expanded ? 0.13 : (_hovered ? 0.09 : 0.055),
              ),
              blurRadius: expanded ? 28 : (_hovered ? 20 : 14),
              offset: Offset(0, expanded ? 12 : (_hovered ? 8 : 5)),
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
                  maxLines: expanded ? null : 5,
                  overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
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
                  onPressed: expanded ? _collapse : _expand,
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
                        expanded ? 'Read less' : 'Read more',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        expanded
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
