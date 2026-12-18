import 'package:flutter/material.dart';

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
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _navigate(String section) {
    switch (section) {
      case 'about':
        _scrollTo(_aboutKey);
        break;
      case 'skills':
        _scrollTo(_skillsKey);
        break;
      case 'projects':
        _scrollTo(_projectsKey);
        break;
      case 'experience':
        _scrollTo(_experienceKey);
        break;
      case 'contact':
        _scrollTo(_contactKey);
        break;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomCursor(
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: 70),
                  HeroSection(onExplore: () => _navigate('about')),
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
                  const AwardsSection(),
                  KeyedSubtree(key: _contactKey, child: const ContactSection()),
                  const FooterSection(),
                ],
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GothamNavbar(onNavigate: _navigate),
            ),
          ],
        ),
      ),
    );
  }
}
