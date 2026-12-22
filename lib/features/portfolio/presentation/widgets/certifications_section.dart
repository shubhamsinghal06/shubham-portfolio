import 'package:material_ui/material_ui.dart';
import '../../data/portfolio_data.dart';
import '../shared/tag_chip.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: PortfolioData.certifications.map((item) => TagChip(item)).toList(),
  );
}
