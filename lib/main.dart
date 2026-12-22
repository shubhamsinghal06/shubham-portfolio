import 'package:flutter/material.dart';

import 'sections/minimal_portfolio_page.dart';

void main() {
  runApp(const ShubhamPortfolioApp());
}

class ShubhamPortfolioApp extends StatelessWidget {
  const ShubhamPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF191B18);
    const paper = Color(0xFFFAFAF8);

    return MaterialApp(
      title: 'Shubham Singhal — Mobile Engineering Specialist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF416B55),
          brightness: Brightness.light,
          surface: paper,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: ink,
          displayColor: ink,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: paper,
          foregroundColor: ink,
          elevation: 0,
        ),
      ),
      home: const MinimalPortfolioPage(),
    );
  }
}
