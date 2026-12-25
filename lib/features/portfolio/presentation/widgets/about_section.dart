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
          const Icon(
            Icons.auto_awesome_rounded,
            size: 13,
            color: AppColors.accent,
          ),
          const SizedBox(width: 8),
          Text(
            'A LITTLE ABOUT ME',
            style: GoogleFonts.manrope(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.7,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Container(height: 1, color: AppColors.line)),
        ],
      ),
      const SizedBox(height: 17),
      _EditorialBio(),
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
          const SizedBox(width: 9),
          Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
      const SizedBox(height: 11),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: PortfolioData.domains.map((item) => TagChip(item)).toList(),
      ),
    ],
  );
}

class _EditorialBio extends StatelessWidget {
  @override
  Widget build(BuildContext context) => RichText(
    text: TextSpan(
      style: GoogleFonts.manrope(
        color: AppColors.ink,
        fontSize: 15,
        height: 1.9,
        fontWeight: FontWeight.w400,
      ),
      children: [
        const TextSpan(text: 'I build '),
        TextSpan(
          text: 'dependable, intuitive',
          style: GoogleFonts.spaceGrotesk(
            color: const Color(0xFF527A9B),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(text: ' mobile products and SDKs, combining cross-platform and native engineering with '),
        TextSpan(
          text: 'Flutter, Swift, and Kotlin',
          style: GoogleFonts.ibmPlexMono(
            color: const Color(0xFF527A9B),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const TextSpan(text: '. Across '),
        TextSpan(
          text: '8+ years',
          style: GoogleFonts.dmSerifDisplay(
            color: const Color(0xFF9A6848),
            fontSize: 19,
          ),
        ),
        const TextSpan(text: ' in fintech, insurance, e-commerce, logistics, and healthcare, I have turned complex product requirements into '),
        TextSpan(
          text: 'accessible, polished digital experiences',
          style: GoogleFonts.caveat(
            color: const Color(0xFF9A6848),
            fontSize: 23,
            fontWeight: FontWeight.w700,
            height: 1.15,
          ),
        ),
        const TextSpan(text: '. My contributions have been recognised with the '),
        TextSpan(
          text: 'Hall of Fame Award (2025)',
          style: GoogleFonts.playfairDisplay(
            color: const Color(0xFF9A6848),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const TextSpan(text: ', alongside recognition from the UK CEO and Cognizant CEO.'),
      ],
    ),
  );
}
