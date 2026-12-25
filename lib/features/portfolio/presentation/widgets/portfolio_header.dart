import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

class PortfolioHeader extends StatelessWidget {
  const PortfolioHeader({
    super.key,
    required this.onNavigate,
    required this.onSearch,
    this.horizontalPadding = 24,
  });
  final ValueChanged<String> onNavigate;
  final VoidCallback onSearch;
  final double horizontalPadding;

  // The shared section labels used by both desktop and mobile navigation.
  static const items = [
    'About',
    'Experience',
    'Recommendations',
    'Projects',
    'Skills',
    'Recognition',
    'Education',
    'Certifications',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paper,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 12,
            ),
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
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Search portfolio (Ctrl+F / ⌘F)',
                      onPressed: onSearch,
                      icon: const Icon(Icons.search_rounded, color: AppColors.ink),
                    ),
                    if (compact)
                      PopupMenuButton<String>(
                        tooltip: 'Navigate',
                        icon: const Icon(Icons.menu_rounded, color: AppColors.ink),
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
                                  foregroundColor: AppColors.muted,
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
