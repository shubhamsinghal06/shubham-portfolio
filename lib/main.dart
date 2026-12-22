import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/portfolio/presentation/pages/portfolio_page.dart';

void main() => runApp(const ShubhamPortfolioApp());

class ShubhamPortfolioApp extends StatelessWidget {
  const ShubhamPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Shubham Singhal — Mobile Engineering Specialist',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: const PortfolioPage(),
  );
}
