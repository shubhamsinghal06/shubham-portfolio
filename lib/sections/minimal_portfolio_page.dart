import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';

class MinimalPortfolioPage extends StatefulWidget {
  const MinimalPortfolioPage({super.key});

  @override
  State<MinimalPortfolioPage> createState() => _MinimalPortfolioPageState();
}

class _MinimalPortfolioPageState extends State<MinimalPortfolioPage> {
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
        alignment: 0.03,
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
      backgroundColor: _C.paper,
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
                _Header(onNavigate: _navigate),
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
                                  _Hero(onNavigate: _navigate, onOpen: _open),
                                  const SizedBox(height: 30),
                                  _Section(
                                    key: _keys['About'],
                                    number: '01',
                                    title: 'About',
                                    child: _About(),
                                  ),
                                  _Section(
                                    key: _keys['Experience'],
                                    number: '02',
                                    title: 'Experience',
                                    child: _Experience(),
                                  ),
                                  _Section(
                                    key: _keys['Projects'],
                                    number: '03',
                                    title: 'Selected work',
                                    subtitle: 'Products, platforms and SDKs I have helped build.',
                                    child: _Projects(onOpen: _open),
                                  ),
                                  _Section(
                                    key: _keys['Skills'],
                                    number: '04',
                                    title: 'Skills & tools',
                                    child: _Skills(),
                                  ),
                                  _Section(
                                    key: _keys['Achievements'],
                                    number: '05',
                                    title: 'Recognition',
                                    child: _Awards(),
                                  ),
                                  _Section(
                                    key: _keys['Education'],
                                    number: '06',
                                    title: 'Education',
                                    child: _Education(),
                                  ),
                                  _Section(
                                    key: _keys['Certifications'],
                                    number: '07',
                                    title: 'Certifications',
                                    child: _Certifications(),
                                  ),
                                  _Section(
                                    key: _keys['Contact'],
                                    number: '08',
                                    title: 'Get in touch',
                                    child: _Contact(onOpen: _open),
                                  ),
                                  const SizedBox(height: 42),
                                  const Divider(color: _C.line),
                                  const SizedBox(height: 16),
                                  Text(
                                    '© ' +
                                        DateTime.now().year.toString() +
                                        ' Shubham Singhal',
                                    style: const TextStyle(
                                      color: _C.muted,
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

class _C {
  static const ink = Color(0xFF191B18);
  static const muted = Color(0xFF70756E);
  static const accent = Color(0xFF416B55);
  static const line = Color(0xFFE6E8E2);
  static const paper = Color(0xFFFAFAF8);
  static const soft = Color(0xFFF0F3EE);
}

class _Header extends StatelessWidget {
  const _Header({required this.onNavigate});
  final ValueChanged<String> onNavigate;
  static const items = [
    'About',
    'Experience',
    'Projects',
    'Skills',
    'Achievements',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _C.paper,
        border: Border(bottom: BorderSide(color: _C.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 650;
                return Row(
                  children: [
                    InkWell(
                      onTap: () => onNavigate('About'),
                      child: const Text(
                        'SS.',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1.5,
                          color: _C.ink,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (compact)
                      PopupMenuButton<String>(
                        tooltip: 'Navigate',
                        icon: const Icon(Icons.menu_rounded, color: _C.ink),
                        onSelected: onNavigate,
                        itemBuilder: (context) => items
                            .map(
                              (item) =>
                                  PopupMenuItem(value: item, child: Text(item)),
                            )
                            .toList(),
                      )
                    else
                      Wrap(
                        spacing: 18,
                        children: items
                            .map(
                              (item) => TextButton(
                                onPressed: () => onNavigate(item),
                                style: TextButton.styleFrom(
                                  foregroundColor: _C.muted,
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(0, 40),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onNavigate, required this.onOpen});
  final ValueChanged<String> onNavigate;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            CircleAvatar(radius: 4, backgroundColor: _C.accent),
            SizedBox(width: 9),
            Text(
              'MOBILE ENGINEERING SPECIALIST',
              style: TextStyle(
                color: _C.accent,
                fontSize: 11,
                letterSpacing: 1.3,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Text(
          'Hi, I’m Shubham.',
          style: theme.displayMedium?.copyWith(
            color: _C.ink,
            fontWeight: FontWeight.w800,
            letterSpacing: -2.3,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Text(
            'I build thoughtful mobile experiences, scalable apps and developer-friendly SDKs.',
            style: theme.headlineSmall?.copyWith(
              color: _C.ink,
              fontWeight: FontWeight.w500,
              height: 1.35,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            PortfolioData.tagline,
            style: theme.bodyLarge?.copyWith(color: _C.muted, height: 1.75),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton(
              onPressed: () => onNavigate('Projects'),
              style: FilledButton.styleFrom(
                backgroundColor: _C.ink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text('Explore my work'),
            ),
            OutlinedButton(
              onPressed: () => onNavigate('Contact'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _C.ink,
                side: const BorderSide(color: _C.line),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text('Get in touch'),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 18,
          runSpacing: 8,
          children: [
            _Link('LinkedIn', () => onOpen(PortfolioData.linkedin)),
            _Link('GitHub', () => onOpen(PortfolioData.github)),
            _Link('Email', () => onOpen('mailto:' + PortfolioData.email)),
            Text(
              PortfolioData.location,
              style: const TextStyle(color: _C.muted, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    super.key,
    required this.number,
    required this.title,
    required this.child,
    this.subtitle,
  });
  final String number;
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: number == '01' ? 24 : 36, bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 13,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                number,
                style: const TextStyle(
                  color: _C.accent,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                title,
                softWrap: true,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: _C.ink,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 7),
            Text(
              subtitle!,
              style: const TextStyle(color: _C.muted, height: 1.6),
            ),
          ],
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _About extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        PortfolioData.bio,
        style: const TextStyle(color: _C.ink, fontSize: 15, height: 1.85),
      ),
      const SizedBox(height: 20),
      const Text(
        'DOMAINS',
        style: TextStyle(
          color: _C.muted,
          fontSize: 10,
          letterSpacing: 1.4,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 11),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: PortfolioData.domains.map((item) => _Tag(item)).toList(),
      ),
    ],
  );
}

class _Experience extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.experiences
        .map(
          (job) => Padding(
            padding: const EdgeInsets.only(bottom: 25),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 7),
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: _C.accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            job.role,
                            style: const TextStyle(
                              color: _C.ink,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            job.period,
                            style: const TextStyle(
                              color: _C.muted,
                              fontSize: 12,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy achievements',
                            onPressed: () async {
                              final paragraph = job.achievements
                                  .map((item) => item.trim())
                                  .where((item) => item.isNotEmpty)
                                  .join('. ');
                              await Clipboard.setData(
                                ClipboardData(text: paragraph),
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Experience achievements copied',
                                    ),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.copy_rounded, size: 16),
                            color: _C.accent,
                            padding: const EdgeInsets.all(4),
                            constraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 28,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${job.company} · ${job.location}',
                        style: const TextStyle(
                          color: _C.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...job.achievements.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 1),
                                child: Text(
                                  '•',
                                  style: TextStyle(
                                    color: _C.accent,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    color: _C.muted,
                                    fontSize: 13,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}

class _Projects extends StatelessWidget {
  const _Projects({required this.onOpen});
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.projects.asMap().entries.map((entry) {
      final project = entry.value;
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _C.line),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    project.name,
                    softWrap: true,
                    style: const TextStyle(
                      color: _C.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  (entry.key + 1).toString().padLeft(2, '0'),
                  style: const TextStyle(color: _C.muted, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              project.description,
              style: const TextStyle(
                color: _C.muted,
                fontSize: 13,
                height: 1.65,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: project.tags
                  .map((tag) => _Tag(tag, compact: true))
                  .toList(),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  project.highlight,
                  style: const TextStyle(
                    color: _C.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                ...project.links.map(
                  (link) => InkWell(
                    onTap: () => onOpen(link.url),
                    child: Text(
                      link.label,
                      style: const TextStyle(
                        color: _C.ink,
                        fontSize: 12,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }).toList(),
  );
}

class _Skills extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth > 640 ? 2 : 1;
      final width = (constraints.maxWidth - (columns - 1) * 12) / columns;
      return Wrap(
        spacing: 12,
        runSpacing: 12,
        children: PortfolioData.skills
            .map(
              (group) => SizedBox(
                width: width,
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: _C.line),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.title,
                        style: const TextStyle(
                          color: _C.ink,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        group.skills.join('  ·  '),
                        style: const TextStyle(
                          color: _C.muted,
                          fontSize: 12,
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      );
    },
  );
}

class _Awards extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.awards
        .map(
          (award) => Padding(
            padding: const EdgeInsets.only(bottom: 17),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.verified_outlined, color: _C.accent, size: 19),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        award.title,
                        style: const TextStyle(
                          color: _C.ink,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        award.description,
                        style: const TextStyle(
                          color: _C.muted,
                          height: 1.6,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}

class _Education extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    children: PortfolioData.education
        .map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.school_outlined, color: _C.accent, size: 19),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.degree,
                        style: const TextStyle(
                          color: _C.ink,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.institution,
                        style: const TextStyle(color: _C.muted, fontSize: 13),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.detail,
                        style: const TextStyle(color: _C.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}

class _Certifications extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: PortfolioData.certifications.map((item) => _Tag(item)).toList(),
  );
}

class _Contact extends StatelessWidget {
  const _Contact({required this.onOpen});
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(21),
    decoration: BoxDecoration(
      color: _C.soft,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Have a product to build or a problem to solve?',
          style: TextStyle(
            color: _C.ink,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'I would be happy to connect and talk about mobile engineering, product development or collaboration.',
          style: TextStyle(color: _C.muted, height: 1.65, fontSize: 13),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            FilledButton.icon(
              onPressed: () => onOpen('mailto:' + PortfolioData.email),
              icon: const Icon(Icons.mail_outline, size: 17),
              label: Text(PortfolioData.email),
              style: FilledButton.styleFrom(
                backgroundColor: _C.ink,
                foregroundColor: Colors.white,
              ),
            ),
            OutlinedButton(
              onPressed: () => onOpen(PortfolioData.linkedin),
              child: const Text('LinkedIn'),
            ),
            OutlinedButton(
              onPressed: () => onOpen(PortfolioData.github),
              child: const Text('GitHub'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          PortfolioData.phone + ' · ' + PortfolioData.location,
          style: const TextStyle(color: _C.muted, fontSize: 12),
        ),
      ],
    ),
  );
}

class _Tag extends StatelessWidget {
  const _Tag(this.label, {this.compact = false});
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: compact ? 9 : 11,
      vertical: compact ? 5 : 7,
    ),
    decoration: BoxDecoration(
      color: _C.soft,
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: _C.muted,
        fontSize: compact ? 10 : 11,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

class _Link extends StatelessWidget {
  const _Link(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        label,
        style: const TextStyle(
          color: _C.muted,
          fontSize: 12,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  );
}
