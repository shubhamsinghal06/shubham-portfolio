/// Domain entities used by the portfolio feature.

/// A concise, evidence-led achievement displayed in the About section.
class ImpactHighlight {
  final String title;
  final String description;
  final String icon;

  const ImpactHighlight(this.title, this.description, this.icon);
}

class SkillGroup {
  final String title;
  final List<String> skills;
  const SkillGroup(this.title, this.skills);
}

class Project {
  final String name;
  final String description;
  final List<String> tags;
  final String highlight;
  final List<ProjectLink> links;

  const Project({
    required this.name,
    required this.description,
    required this.tags,
    required this.highlight,
    this.links = const [],
  });

  bool get hasLink => links.isNotEmpty;
  String? get primaryUrl => links.isEmpty ? null : links.first.url;
}

class ProjectLink {
  final String label;
  final String url;
  const ProjectLink(this.label, this.url);
}

class Experience {
  final String company;
  final String role;
  final String period;
  final String location;
  final List<String> achievements;
  const Experience({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.achievements,
  });
}

class Award {
  final String title;
  final String description;
  const Award(this.title, this.description);
}

class Education {
  final String institution;
  final String degree;
  final String detail;
  const Education(this.institution, this.degree, this.detail);
}

class Recommendation {
  final String name;
  final String designation;
  final String date;
  final String context;
  final String profileUrl;
  final String photoUrl;
  final String text;

  const Recommendation({
    required this.name,
    required this.designation,
    required this.date,
    required this.context,
    required this.profileUrl,
    required this.photoUrl,
    required this.text,
  });
}
