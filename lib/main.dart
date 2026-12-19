import 'package:flutter/material.dart';
import 'package:zoom_viewer/zoom_viewer.dart';

import 'sections/about_section.dart';
import 'sections/awards_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/footer_section.dart';
import 'sections/hero_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'theme/app_theme.dart';
import 'widgets/custom_cursor.dart';
import 'widgets/gotham_navbar.dart';
import 'widgets/section_indicator.dart';

void main() {
  runApp(const GothamPortfolioApp());
}

class GothamPortfolioApp extends StatelessWidget {
  const GothamPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shubham Singhal — The Dark Knight of Code',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final _scrollController = ScrollController();

  // Section keys — used to scroll to them
  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _awardsKey = GlobalKey();
  final _contactKey = GlobalKey();

  static const _sectionIds = [
    'hero',
    'about',
    'skills',
    'projects',
    'experience',
    'awards',
    'contact',
  ];

  static const _sectionLabels = [
    'Intro',
    'The Knight',
    'Utility Belt',
    'Batcave',
    'Timeline',
    'Trophy Case',
    'Signal',
  ];

  int _currentSection = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateCurrentSection);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateCurrentSection);
    _scrollController.dispose();
    super.dispose();
  }

  GlobalKey _keyForIndex(int i) {
    switch (i) {
      case 0:
        return _heroKey;
      case 1:
        return _aboutKey;
      case 2:
        return _skillsKey;
      case 3:
        return _projectsKey;
      case 4:
        return _experienceKey;
      case 5:
        return _awardsKey;
      case 6:
        return _contactKey;
      default:
        return _heroKey;
    }
  }

  /// Pick the section whose top is the last one above the current scroll position.
  void _updateCurrentSection() {
    if (!_scrollController.hasClients) return;
    final scrollY = _scrollController.offset;
    final probeY = scrollY + 200;

    int bestIndex = 0;
    double bestTop = -double.infinity;

    for (var i = 0; i < _sectionIds.length; i++) {
      final ctx = _keyForIndex(i).currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final top = box.localToGlobal(Offset.zero).dy + scrollY;

      if (top <= probeY && top > bestTop) {
        bestTop = top;
        bestIndex = i;
      }
    }

    if (bestIndex != _currentSection) {
      setState(() => _currentSection = bestIndex);
    }
  }

  void _navigateToSection(int index) {
    final ctx = _keyForIndex(index).currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _navigateByName(String section) {
    final i = _sectionIds.indexOf(section);
    if (i >= 0) _navigateToSection(i);
  }

  @override
  Widget build(BuildContext context) {
    return CustomCursor(
      child: Scaffold(
        body: ZoomViewer(
          minScale: 0.5,
          maxScale: 3.0,
          enablePan: true,
          resetOnDoubleTap: true,
          child: Stack(
            children: [
              // ── Main scroll content ──
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    const SizedBox(height: 70),
                    KeyedSubtree(
                      key: _heroKey,
                      child: HeroSection(
                        onExplore: () => _navigateByName('about'),
                      ),
                    ),
                    KeyedSubtree(key: _aboutKey, child: const AboutSection()),
                    KeyedSubtree(key: _skillsKey, child: const SkillsSection()),
                    KeyedSubtree(
                      key: _projectsKey,
                      child: const ProjectsSection(),
                    ),
                    KeyedSubtree(
                      key: _experienceKey,
                      child: const ExperienceSection(),
                    ),
                    KeyedSubtree(key: _awardsKey, child: const AwardsSection()),
                    KeyedSubtree(
                      key: _contactKey,
                      child: const ContactSection(),
                    ),
                    const FooterSection(),
                  ],
                ),
              ),

              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: GothamNavbar(onNavigate: _navigateByName),
              ),

              Positioned(
                right: 20,
                top: 0,
                bottom: 0,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SingleChildScrollView(
                    child: SectionIndicator(
                      labels: _sectionLabels,
                      currentIndex: _currentSection,
                      onTap: _navigateToSection,
                    ),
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
