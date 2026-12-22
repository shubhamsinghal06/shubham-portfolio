import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/portfolio/presentation/pages/portfolio_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keep Android's gesture/three-button navigation and iOS system gestures
  // enabled while drawing edge-to-edge with correctly styled system icons.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.soft,
      systemNavigationBarDividerColor: AppColors.line,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
    ),
  );

  runApp(const ShubhamPortfolioApp());
}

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
