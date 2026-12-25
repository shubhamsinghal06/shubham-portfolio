import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../shared/tag_chip.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            width: 3,
            height: 15,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'A LITTLE ABOUT ME',
            style: GoogleFonts.manrope(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.7,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: Container(height: 1, color: AppColors.line)),
        ],
      ),
      const SizedBox(height: 18),
      const _EditorialBio(),
      const SizedBox(height: 30),
      Row(
        children: [
          Text(
            'DOMAINS',
            style: GoogleFonts.manrope(
              color: AppColors.muted,
              fontSize: 10,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Container(height: 1, color: AppColors.line)),
        ],
      ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: PortfolioData.domains.map((item) => TagChip(item)).toList(),
      ),
    ],
  );
}

class _EditorialBio extends StatelessWidget {
  const _EditorialBio();

  static const _forest = Color(0xFF315C4B);
  static const _brass = Color(0xFF967044);

  @override
  Widget build(BuildContext context) => RichText(
    text: TextSpan(
      style: GoogleFonts.manrope(
        color: AppColors.ink,
        fontSize: 15,
        height: 1.85,
        fontWeight: FontWeight.w400,
      ),
      children: [
        const TextSpan(text: 'I build '),
        TextSpan(
          text: 'dependable, intuitive',
          style: GoogleFonts.spaceGrotesk(
            color: _forest,
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(
          text: ' mobile products and SDKs, combining cross-platform and native engineering with ',
        ),
        TextSpan(
          text: 'Flutter, Swift, and Kotlin',
          style: GoogleFonts.outfit(
            color: _forest,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(text: '. Across '),
        TextSpan(
          text: '8+ years',
          style: GoogleFonts.spaceGrotesk(
            color: _brass,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        const TextSpan(
          text: ' in fintech, insurance, e-commerce, logistics, and healthcare, I have turned complex product requirements into ',
        ),
        TextSpan(
          text: 'accessible, polished digital experiences',
          style: GoogleFonts.dmSans(
            color: _forest,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(
          text: '. My contributions have been recognised with the ',
        ),
        TextSpan(
          text: 'Hall of Fame Award (2025)',
          style: GoogleFonts.manrope(
            color: _brass,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const TextSpan(text: ', alongside recognition from the '),
        TextSpan(
          text: 'UK CEO',
          style: GoogleFonts.playfairDisplay(
            color: _forest,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(text: ' and '),
        TextSpan(
          text: 'Cognizant CEO',
          style: GoogleFonts.playfairDisplay(
            color: _forest,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(text: '.'),
      ],
    ),
  );
}
