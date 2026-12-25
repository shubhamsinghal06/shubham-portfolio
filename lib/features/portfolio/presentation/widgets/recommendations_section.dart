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
  State<RecommendationsSection> createState() => RecommendationsSectionState();
}

class RecommendationsSectionState extends State<RecommendationsSection> {
  final _scrollController = ScrollController();
  late final List<GlobalKey<_RecommendationCardState>> _cardKeys =
      List.generate(PortfolioData.recommendations.length, (_) => GlobalKey<_RecommendationCardState>());

  Future<void> openRecommendation(String name) async {
    final index = PortfolioData.recommendations.indexWhere((item) => item.name == name);
    if (index < 0) return;
    if (_scrollController.hasClients) {
      final screenWidth = MediaQuery.sizeOf(context).width;
      final cardWidth = screenWidth < 650
          ? (screenWidth * 0.78).clamp(250.0, 310.0).toDouble()
          : 440.0;
      final extent = cardWidth + 16.0;
      await _scrollController.animateTo(
        (index * extent).clamp(0.0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _cardKeys[index].currentState?._expand();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 650;
        // Keep the carousel anchored to the section's left edge. On mobile,
        // narrower cards intentionally reveal the next card on the right.
        final double cardWidth = compact
            ? (constraints.maxWidth * 0.78).clamp(250.0, 310.0).toDouble()
            : 440.0;
        const cardGap = 16.0;
        final itemExtent = cardWidth + cardGap;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 300,
              child: ListView.separated(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                physics: _RecommendationSnapPhysics(itemExtent: itemExtent),
                clipBehavior: Clip.none,
                padding: EdgeInsets.only(
                  left: 0,
                  top: 4,
                  bottom: 14,
                  right: compact ? 20 : 0,
                ),
                itemCount: PortfolioData.recommendations.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: cardGap),
                itemBuilder: (context, index) => SizedBox(
                  width: cardWidth,
                  child: Align(
                    alignment: Alignment.topLeft,
                    heightFactor: 1,
                    child: _RecommendationCard(
                      key: _cardKeys[index],
                      recommendation: PortfolioData.recommendations[index],
                      width: cardWidth,
                      carouselItemExtent: itemExtent,
                      pageScrollController: widget.pageScrollController,
                      carouselScrollController: _scrollController,
                      onExpand: widget.onRegisterCollapse,
                      onCollapse: () => widget.onRegisterCollapse(null),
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
      },
    );
  }
}

class _RecommendationSnapPhysics extends ScrollPhysics {
  const _RecommendationSnapPhysics({required this.itemExtent, super.parent});

  final double itemExtent;

  @override
  _RecommendationSnapPhysics applyTo(ScrollPhysics? ancestor) {
    return _RecommendationSnapPhysics(
      itemExtent: itemExtent,
      parent: buildParent(ancestor),
    );
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    final tolerance = toleranceFor(position);
    if ((velocity.abs() <= tolerance.velocity) &&
        (position.pixels - position.minScrollExtent).abs() <=
            tolerance.distance) {
      return null;
    }

    var page = (position.pixels / itemExtent).round();
    if (velocity > 300) {
      page = (position.pixels / itemExtent).floor() + 1;
    } else if (velocity < -300) {
      page = (position.pixels / itemExtent).ceil() - 1;
    }

    final target = (page * itemExtent)
        .clamp(position.minScrollExtent, position.maxScrollExtent)
        .toDouble();

    if ((target - position.pixels).abs() <= tolerance.distance) {
      return null;
    }

    return ScrollSpringSimulation(
      SpringDescription(mass: 1, stiffness: 180, damping: 24),
      position.pixels,
      target,
      velocity,
      tolerance: tolerance,
    );
  }
}

class _RecommendationCard extends StatefulWidget {
  const _RecommendationCard({
    super.key,
    required this.recommendation,
    required this.width,
    required this.carouselItemExtent,
    required this.pageScrollController,
    required this.carouselScrollController,
    required this.onExpand,
    required this.onCollapse,
  });

  final Recommendation recommendation;
  final double width;
  final double carouselItemExtent;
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

  void _snapCarouselToNearestCard() {
    final controller = widget.carouselScrollController;
    if (!controller.hasClients) return;

    final position = controller.position;
    final target = (position.pixels / widget.carouselItemExtent).round() *
        widget.carouselItemExtent;
    controller.animateTo(
      target.clamp(position.minScrollExtent, position.maxScrollExtent).toDouble(),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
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
              // The expanded card lives in an overlay, so forward vertical
              // drags to the page and horizontal drags to the carousel.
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
              onHorizontalDragEnd: (_) {
                _snapCarouselToNearestCard();
                _collapse();
              },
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
    final avatarCacheSize =
        (48 * MediaQuery.devicePixelRatioOf(context)).round();

    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        constraints: expanded
            ? BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.75,
              )
            : const BoxConstraints(),
        clipBehavior: Clip.antiAlias,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.network(
                        recommendation.photoUrl,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        cacheWidth: avatarCacheSize,
                        cacheHeight: avatarCacheSize,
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
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: const Icon(
                        Icons.open_in_new_rounded,
                        size: 14,
                        color: AppColors.muted,
                      ),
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
              if (expanded)
                Flexible(
                  fit: FlexFit.loose,
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Text(
                      recommendation.text,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 12,
                        height: 1.65,
                      ),
                    ),
                  ),
                )
              else
                Text(
                  recommendation.text,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 12,
                    height: 1.65,
                  ),
                ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: expanded ? _collapse : _expand,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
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