import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color gothamNight = Color(0xFF0A0E1A);
  static const Color batYellow = Color(0xFFF5C518);
  static const Color glowYellow = Color(0xFFFFD700);
  static const Color cardSurface = Color(0xFF1A1F2E);
  static const Color softWhite = Color(0xFFE8E8E8);
  static const Color mutedGray = Color(0xFF8B93A7);
  static const Color bloodRed = Color(0xFFDC143C);
}

class AppTextStyles {
  static TextStyle heroTitle() => GoogleFonts.bebasNeue(
    color: AppColors.softWhite,
    fontSize: 72,
    letterSpacing: 4,
    height: 1.0,
  );

  static TextStyle sectionTitle() => GoogleFonts.bebasNeue(
    color: AppColors.softWhite,
    fontSize: 48,
    letterSpacing: 3,
  );

  static TextStyle body() =>
      GoogleFonts.inter(color: AppColors.softWhite, fontSize: 16, height: 1.6);

  static TextStyle muted() =>
      GoogleFonts.inter(color: AppColors.mutedGray, fontSize: 14, height: 1.5);

  static TextStyle accent() => GoogleFonts.bebasNeue(
    color: AppColors.batYellow,
    fontSize: 20,
    letterSpacing: 2,
  );
}

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.gothamNight,
    primaryColor: AppColors.batYellow,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.batYellow,
      secondary: AppColors.glowYellow,
      surface: AppColors.cardSurface,
    ),
    textTheme: TextTheme(
      bodyMedium: AppTextStyles.body(),
      bodySmall: AppTextStyles.muted(),
    ),
    useMaterial3: true,
  );
}
