import 'package:material_ui/material_ui.dart';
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
import '../widgets/skills_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _scrollContentKey = GlobalKey();

  final _keys = <String, GlobalKey>{
    for (final label in [
      'About',
      'Experience',
      'Projects',
      'Skills',
      'Achievements',
      'Education',
      'Certifications',
      'Contact',
    ])
      label: GlobalKey(),
  };

  void _navigate(String label) {
    final target = _keys[label]?.currentContext;
    final contentContext = _scrollContentKey.currentContext;
    if (target == null || contentContext == null || !_scrollController.hasClients) {
      return;
    }

    // Calculate the heading's position in the scroll content itself. This is
    // more reliable than ensureVisible when browser pinch-zoom changes the
    // mobile viewport's visual scale.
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
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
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
      body: LayoutBuilder(
        builder: (context, constraints) => Column(
          children: [
            PortfolioHeader(onNavigate: _navigate),
            Expanded(
              child: SelectionArea(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: SizedBox(
                    key: _scrollContentKey,
                    width: constraints.maxWidth,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 34,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeroSection(onNavigate: _navigate, onOpen: _open),
                              const SizedBox(height: 30),
                              PortfolioSection(
                                headingKey: _keys['About'],
                                number: '01',
                                title: 'About',
                                child: AboutSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Experience'],
                                number: '02',
                                title: 'Experience',
                                child: ExperienceSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Projects'],
                                number: '03',
                                title: 'Selected work',
                                subtitle: 'Products, platforms and SDKs I have helped build.',
                                child: ProjectsSection(onOpen: _open),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Skills'],
                                number: '04',
                                title: 'Skills & tools',
                                child: SkillsSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Achievements'],
                                number: '05',
                                title: 'Recognition',
                                child: RecognitionSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Education'],
                                number: '06',
                                title: 'Education',
                                child: EducationSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Certifications'],
                                number: '07',
                                title: 'Certifications',
                                child: CertificationsSection(),
                              ),
                              PortfolioSection(
                                headingKey: _keys['Contact'],
                                number: '08',
                                title: 'Get in touch',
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
    );
  }
}
