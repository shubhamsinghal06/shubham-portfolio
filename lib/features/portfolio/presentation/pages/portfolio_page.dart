import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/certifications_section.dart';
import '../widgets/education_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/portfolio_header.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/recognition_section.dart';
import '../widgets/recommendations_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/portfolio_search.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _keyboardFocusNode = FocusNode();
  final _scrollContentKey = GlobalKey();
  final _experienceKey = GlobalKey<ExperienceSectionState>();
  final _recommendationsKey = GlobalKey<RecommendationsSectionState>();
  final _projectsKey = GlobalKey<ProjectsSectionState>();
  VoidCallback? _collapseExpandedRecommendation;

  // Use the same labels as the navigation menu so section titles, menu
  // entries and navigation identifiers cannot drift apart.
  final _keys = <String, GlobalKey>{
    for (final label in PortfolioHeader.items) label: GlobalKey(),
  };

  void _openSearch() async {
    final result = await showDialog<PortfolioSearchEntry>(
      context: context,
      barrierColor: AppColors.ink.withValues(alpha: 0.38),
      builder: (_) => const PortfolioSearchDialog(),
    );
    if (!mounted || result == null) return;
    _navigate(result.section);
    await Future<void>.delayed(const Duration(milliseconds: 430));
    if (!mounted || result.target == null) return;
    switch (result.section) {
      case 'Experience':
        _experienceKey.currentState?.openCompany(result.target!, role: result.subtarget);
        break;
      case 'Recommendations':
        await _recommendationsKey.currentState?.openRecommendation(result.target!);
        break;
      case 'Projects':
        _projectsKey.currentState?.openProject(result.target!);
        break;
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.keyF &&
        (HardwareKeyboard.instance.isControlPressed ||
            HardwareKeyboard.instance.isMetaPressed)) {
      _openSearch();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _navigate(String label) {
    final target = _keys[label]?.currentContext;
    final contentContext = _scrollContentKey.currentContext;
    if (target == null || contentContext == null || !_scrollController.hasClients) {
      return;
    }

    // Align the divider above the section heading at the top of the scroll content.
    // Measuring within the scroll content avoids ensureVisible issues with browser pinch-zoom.
    final targetObject = target.findRenderObject();
    final contentObject = contentContext.findRenderObject();
    if (targetObject is! RenderBox || contentObject is! RenderBox) return;

    final targetOffset = targetObject.localToGlobal(
      Offset.zero,
      ancestor: contentObject,
    ).dy;
    final position = _scrollController.position;
    final destination = targetOffset.clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    ).toDouble();

    _scrollController.animateTo(
      destination,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _open(String value) async {
    final uri = Uri.tryParse(value);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: Focus(
        autofocus: true,
        focusNode: _keyboardFocusNode,
        onKeyEvent: _handleKeyEvent,
        child: SafeArea(
        top: true,
        bottom: MediaQuery.sizeOf(context).width >= 650,
        child: LayoutBuilder(
        builder: (context, constraints) => Column(
          children: [
            if (MediaQuery.sizeOf(context).width >= 650)
              PortfolioHeader(onNavigate: _navigate, onSearch: _openSearch),
            Expanded(
              child: Listener(
                // The expanded recommendation is an overlay. Taps outside it
                // land on this page listener and collapse it, while the
                // underlying control still receives its normal interaction.
                onPointerDown: (_) => _collapseExpandedRecommendation?.call(),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: SizedBox(
                    key: _scrollContentKey,
                    width: constraints.maxWidth,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 24,
                            right: 24,
                            top: MediaQuery.sizeOf(context).width < 650 ? 0 : 34,
                            bottom: 34,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (MediaQuery.sizeOf(context).width < 650) ...[
                                PortfolioHeader(
                                  onNavigate: _navigate,
                                  onSearch: _openSearch,
                                  horizontalPadding: 0,
                                ),
                                const SizedBox(height: 24),
                              ],
                              HeroSection(onNavigate: _navigate, onOpen: _open),
                              const SizedBox(height: 10),
                              PortfolioSection(
                                headingKey: _keys['About'],
                                onHeadingTap: () => _navigate('About'),
                                number: '01',
                                title: 'About',
                                child: AboutSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Experience'],
                                onHeadingTap: () => _navigate('Experience'),
                                number: '02',
                                title: 'Experience',
                                child: ExperienceSection(key: _experienceKey),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Recommendations'],
                                onHeadingTap: () => _navigate('Recommendations'),
                                number: '03',
                                title: 'Recommendations',
                                child: RecommendationsSection(
                                  key: _recommendationsKey,
                                  pageScrollController: _scrollController,
                                  onRegisterCollapse: (collapse) =>
                                      _collapseExpandedRecommendation = collapse,
                                ),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Projects'],
                                onHeadingTap: () => _navigate('Projects'),
                                number: '04',
                                title: 'Projects',
                                child: ProjectsSection(key: _projectsKey, onOpen: _open),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Skills'],
                                onHeadingTap: () => _navigate('Skills'),
                                number: '05',
                                title: 'Skills',
                                child: SkillsSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Recognition'],
                                onHeadingTap: () => _navigate('Recognition'),
                                number: '06',
                                title: 'Recognition',
                                child: RecognitionSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Education'],
                                onHeadingTap: () => _navigate('Education'),
                                number: '07',
                                title: 'Education',
                                child: EducationSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Certifications'],
                                onHeadingTap: () => _navigate('Certifications'),
                                number: '08',
                                title: 'Certifications',
                                child: CertificationsSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Contact'],
                                onHeadingTap: () => _navigate('Contact'),
                                number: '09',
                                title: 'Contact',
                                child: ContactSection(onOpen: _open),
                              ),
                              const SizedBox(height: 42),
                              const Divider(color: AppColors.line),
                              const SizedBox(height: 16),
                              Text(
                                '© ${DateTime.now().year} Shubham Singhal',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      ),
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width < 650
          ? Container(
              decoration: BoxDecoration(
                color: AppColors.soft,
                border: const Border(top: BorderSide(color: AppColors.line)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.ink.withValues(alpha: 0.06),
                    blurRadius: 14,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 9, 16, 2),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.grid_view_rounded,
                            size: 13,
                            color: AppColors.accent,
                          ),
                          const SizedBox(width: 7),
                          Text(
                            'JUMP TO SECTION',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(12, 5, 12, 9),
                      child: Row(
                        children: PortfolioHeader.items
                            .map(
                              (item) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: TextButton(
                                  onPressed: () => _navigate(item),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.ink,
                                    backgroundColor: AppColors.paper,
                                    side: const BorderSide(
                                      color: AppColors.line,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    minimumSize: const Size(0, 36),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    item,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
