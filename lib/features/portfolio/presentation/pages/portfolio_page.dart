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
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
        // Keep section headings comfortably below the top edge on phones.
        alignment: MediaQuery.sizeOf(context).width < 650 ? 0.12 : 0.03,
      );
    }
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
        builder: (context, constraints) => InteractiveViewer(
          minScale: 0.9,
          maxScale: 1.5,
          scaleEnabled: true,
          panEnabled: true,
          alignment: Alignment.topCenter,
          boundaryMargin: EdgeInsets.zero,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: Column(
              children: [
                PortfolioHeader(onNavigate: _navigate),
                Expanded(
                  child: SelectionArea(
                    child: SingleChildScrollView(
                      child: SizedBox(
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
                                    key: _keys['About'],
                                    number: '01',
                                    title: 'About',
                                    child: AboutSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Experience'],
                                    number: '02',
                                    title: 'Experience',
                                    child: ExperienceSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Projects'],
                                    number: '03',
                                    title: 'Selected work',
                                    subtitle: 'Products, platforms and SDKs I have helped build.',
                                    child: ProjectsSection(onOpen: _open),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Skills'],
                                    number: '04',
                                    title: 'Skills & tools',
                                    child: SkillsSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Achievements'],
                                    number: '05',
                                    title: 'Recognition',
                                    child: RecognitionSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Education'],
                                    number: '06',
                                    title: 'Education',
                                    child: EducationSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Certifications'],
                                    number: '07',
                                    title: 'Certifications',
                                    child: CertificationsSection(),
                                  ),
                                  PortfolioSection(
                                    key: _keys['Contact'],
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
        ),
      ),
    );
  }
}
