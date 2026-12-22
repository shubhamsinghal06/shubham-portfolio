import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/portfolio_entities.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _featuredSkills = [
    'Flutter',
    'Dart',
    'Swift',
    'Kotlin',
    'Bloc',
    'Clean Architecture',
    'Firebase',
    'CI/CD',
  ];

  static const List<SkillGroup> _additionalGroups = [
    SkillGroup('Languages & Mobile', [
      'Java', 'XML', 'SwiftUI', 'UIKit', 'Jetpack Compose',
    ]),
    SkillGroup('Architecture & State Management', [
      'OOP', 'SOLID', 'MVVM', 'TDD', 'Provider',
    ]),
    SkillGroup('Testing & Delivery', [
      'Unit Tests', 'Bloc Tests', 'Repository Tests', 'Widget Tests',
      'Fastlane', 'Jenkins', 'GitHub Actions', 'TestFlight', 'Azure DevOps',
    ]),
    SkillGroup('Backend, Cloud & Data', [
      'REST', 'GraphQL', 'WooCommerce Serverless', 'SQLite', 'Hive',
      'Firestore', 'Adobe Target', 'Adobe Analytics', 'Decibel SDK',
    ]),
    SkillGroup('SDKs & Developer Tools', [
      'CocoaPods', 'Swift Package Manager', 'Maven Central', 'pub.dev',
      'Dart DevTools', 'Flutter Inspector',
    ]),
    SkillGroup('UI, Accessibility & Conversational', [
      'Figma', 'Zeplin', 'VoiceOver', 'TalkBack', 'Adaptive Layouts',
      'Dialogflow', 'Chatbot',
    ]),
    SkillGroup('Device, Real-Time & Integrations', [
      'BLE', 'Haptic Feedback', 'Video/Audio', 'Image Processing',
      'Sockets', 'Firestore Listeners', 'ConnectyCube', 'Quickblox',
    ]),
    SkillGroup('Payments, Maps & Utilities', [
      'Razorpay', 'Paytm', 'Stripe', 'Ubiz', 'Google Maps', 'Polylines',
      'CSV Export', 'PDF Generation', 'Isolate (Dart)',
      'Coroutines (Kotlin)', 'DispatchQueue (Swift)',
    ]),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Core technologies',
        style: TextStyle(
          color: AppColors.ink,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _featuredSkills.map(_buildChip).toList(),
      ),
      const SizedBox(height: 12),
      Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 12),
            childrenPadding: const EdgeInsets.only(bottom: 8),
            title: const Text(
              'Explore all skills',
              style: TextStyle(
                color: AppColors.ink,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'More tools, frameworks & technologies',
              style: TextStyle(color: AppColors.muted, fontSize: 11),
            ),
            iconColor: AppColors.accent,
            collapsedIconColor: AppColors.muted,
            children: _additionalGroups.map((group) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Divider(height: 1, color: AppColors.line),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.title,
                          style: const TextStyle(
                            color: AppColors.ink,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 7,
                          runSpacing: 7,
                          children: group.skills.map(_buildChip).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );

  Widget _buildChip(String skill) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFF7F8FA),
      border: Border.all(color: AppColors.line),
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(
      skill,
      style: const TextStyle(
        color: AppColors.muted,
        fontSize: 11,
        height: 1.2,
      ),
    ),
  );
}
