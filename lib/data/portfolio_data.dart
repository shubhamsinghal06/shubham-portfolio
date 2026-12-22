class PortfolioData {
  static const String name = 'SHUBHAM SINGHAL';
  static const String alias = 'THE DARK KNIGHT OF CODE';
  static const String role = 'Mobile Engineering Specialist';
  static const String tagline =
      '8+ years forging high-impact cross-platform apps & mobile SDKs with Flutter, Swift & Kotlin.';

  static const String bio =
      'By day, a mobile engineer building fintech & enterprise solutions. '
      'By night, crafting pixel-perfect experiences with Flutter, SwiftUI & Jetpack Compose. '
      '8+ years in the trenches of fintech, insurance, e-commerce, logistics & healthcare. '
      'Hall of Fame Award 2025. Recognized by UK CEO & Cognizant CEO. '
      'I don\'t build apps. I protect users from bad UX.';

  static const String location = 'Sonipat, Haryana, India · Remote / Delhi NCR';
  static const String email = 'shubham61722@gmail.com';
  static const String phone = '+91-9254715136';
  static const String linkedin = 'https://linkedin.com/in/shubhamsinghal06';
  static const String github = 'https://github.com/shubhamsinghal06';

  static const List<String> domains = [
    'FinTech & Banking',
    'Insurance',
    'E-commerce & Retail',
    'Logistics & Supply Chain',
    'Healthcare & Healthtech',
  ];

  static const List<SkillGroup> skills = [
    SkillGroup('Languages & Platforms', [
      'Dart',
      'Kotlin',
      'Swift',
      'Java',
      'XML',
    ]),
    SkillGroup('Mobile Frameworks', [
      'Flutter',
      'SwiftUI',
      'UIKit',
      'Jetpack Compose',
    ]),
    SkillGroup('Architecture', [
      'OOP',
      'SOLID',
      'MVVM',
      'Clean Architecture',
      'TDD',
    ]),
    SkillGroup('State Management', ['Bloc', 'Provider']),
    SkillGroup('Testing', [
      'Unit Tests',
      'Bloc Tests',
      'Repository Tests',
      'Widget Tests',
    ]),
    SkillGroup('CI/CD & DevOps', [
      'Fastlane',
      'Jenkins',
      'GitHub Actions',
      'TestFlight',
      'Azure DevOps',
    ]),
    SkillGroup('SDK Distribution', [
      'CocoaPods',
      'Swift Package Manager',
      'Maven Central',
      'pub.dev',
    ]),
    SkillGroup('APIs & Backend', ['REST', 'GraphQL', 'WooCommerce Serverless']),
    SkillGroup('Databases', ['SQLite', 'Hive', 'Firestore']),
    SkillGroup('Cloud & Analytics', [
      'Firebase',
      'Adobe Target',
      'Adobe Analytics',
      'Decibel SDK',
    ]),
    SkillGroup('UI/UX & Accessibility', [
      'Figma',
      'Zeplin',
      'VoiceOver',
      'TalkBack',
      'Adaptive Layouts',
    ]),
    SkillGroup('Device Features', [
      'BLE',
      'Haptic Feedback',
      'Video/Audio',
      'Image Processing',
    ]),
    SkillGroup('Real-Time', [
      'Sockets',
      'Firestore Listeners',
      'ConnectyCube',
      'Quickblox',
    ]),
    SkillGroup('Payments', ['Razorpay', 'Paytm', 'Stripe', 'Ubiz']),
    SkillGroup('Maps & Files', [
      'Google Maps',
      'Polylines',
      'CSV Export',
      'PDF Generation',
    ]),
    SkillGroup('Multithreading', [
      'Isolate (Dart)',
      'Coroutines (Kotlin)',
      'DispatchQueue (Swift)',
    ]),
    SkillGroup('Dev Tools', ['Dart DevTools', 'Flutter Inspector']),
    SkillGroup('Conversational UI', ['Dialogflow', 'Chatbot']),
  ];

  static const List<Project> projects = [
    Project(
      name: 'Bread Partners SDK',
      description: 'Designed UI components & WebView-based flows for in-app credit applications and purchases. Shipped as Android SDK, CocoaPods SDK & Swift Package Manager SDK.',
      tags: ['Android SDK', 'CocoaPods', 'SPM', 'FinTech'],
      highlight: 'Millions in new revenue',
      links: [
        ProjectLink('Android SDK', 'https://github.com/shubhamsinghal06'),
        ProjectLink('CocoaPods', 'https://github.com/shubhamsinghal06'),
        ProjectLink('Swift Package', 'https://github.com/shubhamsinghal06'),
      ],
    ),
    Project(
      name: 'HTH GeoBlue',
      description: 'Optimized for inclusive use — from finding doctors to submitting claims. Built a native Okta Flutter plugin enabling secure global healthcare services. Full TalkBack & VoiceOver support.',
      tags: ['Flutter', 'Okta Plugin', 'Accessibility', 'Healthcare'],
      highlight: 'Global healthcare at scale',
      links: [
        ProjectLink(
          'apps.apple',
          'https://apps.apple.com/us/app/bcbs-global-solutions/id500753535',
        ),
      ],
    ),
    Project(
      name: 'Bread Financial',
      description: 'Banking app providing payment solutions & credit cards for 400+ brands. Integrated FraudNet SDK, screen recordings, Crashlytics, and brand-specific theming.',
      tags: ['iOS', 'Android', 'FinTech', 'FraudNet', 'Crashlytics'],
      highlight: '400+ brands served',
      links: [
        ProjectLink(
          'play.google',
          'https://play.google.com/store/apps/details?id=com.lonoperationsllc.breadmobile&hl=en_IN',
        ),
      ],
    ),
    Project(
      name: 'Republic of Chicken',
      description: 'Integrated Google Maps with polylines for real-time delivery tracking. Razorpay & Paytm payments. WooCommerce serverless backend for fast, scalable performance.',
      tags: ['Flutter', 'Google Maps', 'Razorpay', 'WooCommerce'],
      highlight: 'Real-time delivery tracking',
      links: [
        ProjectLink(
          'web site',
          'https://fisheyedesign.in/republic-of-chicken/',
        ),
      ],
    ),
    Project(
      name: 'Flowly App',
      description: 'Relaxation training app with Unity modules for immersive experiences. GraphQL APIs for real-time data flow.',
      tags: ['Flutter', 'Unity', 'GraphQL'],
      highlight: 'Immersive Unity modules',
      links: [
        ProjectLink(
          'apps.apple',
          'https://apps.apple.com/us/app/flowly-relaxation-training/id1485955236',
        ),
      ],
    ),
    Project(
      name: 'Shadow Book App',
      description: 'Rifle inventory app for Army personnel. CSV creator, PDF generator, custom themes, local DB migration, light & dark modes.',
      tags: ['Flutter', 'SQLite', 'PDF', 'Defense'],
      highlight: 'Mission-critical inventory',
      links: [
        ProjectLink(
          'apps.apple',
          'https://apps.apple.com/tr/app/shadow-book-enterprise/id1536476052',
        ),
      ],
    ),
    Project(
      name: 'Base Classes Package',
      description: 'Published reusable widget package on pub.dev — easy integration for widget creation.',
      tags: ['pub.dev', 'Flutter', 'Open Source'],
      highlight: 'Open source on pub.dev',
      links: [ProjectLink('pub.dev', 'https://pub.dev/packages/base_classes')],
    ),
    Project(
      name: 'SkWids',
      description: 'Maintained & enhanced Android app with custom bundle library (local assets, MP3s, images, SQLite). Integrated haptic feedback.',
      tags: ['Android', 'SQLite', 'Haptics'],
      highlight: 'Custom bundle library',
      links: [
        ProjectLink(
          'play.google',
          'https://play.google.com/store/apps/details?id=com.southwestern.skwids.kids',
        ),
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      company: 'Tide',
      role: 'Engineer, Mobile — 3',
      period: '01 Sep 2025 – 06 Feb 2027',
      location: 'Delhi (Remote)',
      achievements: [
        'Recognized by Head of Engineering & UK CEO for delivering a stable, high-performing Profile Entry Point',
        'Built Multi-Payment Options (Account, Cards, UPI AutoPay) and led UPI Payments integration across all billing flows',
        'Co-authored auto-charge architecture that reversed subscription conversion drops',
        'Led end-to-end Business Phone Number (eSIM) delivery: provisioning, porting, Data Boost',
        'Built Server-Driven UI (SDUI) widgets that enabled upsells and pricing updates without requiring app releases',
        'Improved localization across the UK, EU and India, supported by Patrol end-to-end testing and controlled LaunchDarkly rollouts',
      ],
    ),
    Experience(
      company: 'Bread Financial',
      role: 'Engineer 3 — Floater Tech Lead',
      period: '01 Jul 2025 – 31 Aug 2025',
      location: 'Bangalore (Remote)',
      achievements: [
        'Served as Floater Tech Lead for all four mobile teams, providing technical leadership, architectural guidance and cross-team support',
        'Acted as a technical gatekeeper for the mobile codebase, maintaining engineering quality, consistency and long-term scalability',
        'Served as the escalation point for high-priority engineering issues that required support beyond individual teams',
        'Prioritized and resolved critical technical debt in the CI/CD workflow, improving delivery reliability and overall development efficiency',
      ],
    ),
    Experience(
      company: 'Bread Financial',
      role: 'Engineer 2',
      period: '25 Sep 2023 – 30 Jun 2025',
      location: 'Bangalore (Remote)',
      achievements: [
        'Designed and delivered high-impact mobile SDKs for iOS and Android, enabling new partner experiences and revenue streams worth millions',
        'Hall of Fame Award (2025) for exceptional performance across 2024',
        'Q3 Department Award (2024) for outstanding contributions',
        '7 consecutive monthly Associate Recognitions for consistent excellence',
        'Served as a Mobile Subject Matter Expert, mentoring engineers and coordinating onshore and offshore teams to deliver reliable mobile solutions',
        'Integrated and supported critical third-party SDKs, including FraudNet, Adobe Target, Adobe Analytics and Decibel, strengthening fraud prevention, analytics and product experimentation',
        'Certified in Targeted Selection Interview techniques — applied in hiring',
      ],
    ),
    Experience(
      company: 'Cognizant',
      role: 'Associate Project',
      period: '22 Oct 2021 – 22 Sep 2023',
      location: 'Noida',
      achievements: [
        'Received recognition from Cognizant CEO Ravi Kumar for designing and developing a native-backed Okta Flutter plugin that was adopted across multiple Flutter projects',
        'Trained more than 50 associates in Flutter, ranging from entry-level engineers to senior architects, helping strengthen mobile engineering capability across teams',
        'Led the release lifecycle for multiple client mobile applications on both iOS and Android, coordinating readiness and store delivery',
        'Prepared High-Level Design (HLD) and Low-Level Design (LLD) documents to clarify technical decisions and streamline the integration of new features',
        'Assisted in mobile developer hiring',
      ],
    ),
    Experience(
      company: 'Algoworks',
      role: 'Software Developer',
      period: '25 Feb 2019 – 20 Oct 2021',
      location: 'Noida',
      achievements: [
        'Led and supported junior Flutter developers across multiple projects, coordinating implementation, reviewing progress and helping the team deliver to plan',
        'Frequently took ownership of delayed projects, identified delivery risks and brought execution back on track through practical planning and focused coordination',
        'Prepared detailed estimates for hybrid and native mobile projects, helping teams plan effort, allocate resources and set realistic delivery timelines',
        'Delivered multiple iOS and Android applications to their respective app stores, following platform guidelines and managing smooth release cycles',
        'Contributed to recruitment by interviewing mobile engineering candidates and supporting the hiring of backend engineers',
      ],
    ),
    Experience(
      company: 'iWebServices',
      role: 'Software Engineer',
      period: '11 Jun 2018 – 15 Feb 2019',
      location: 'Noida',
      achievements: [
        'Developed native Android applications and implemented Bluetooth Low Energy (BLE) integrations for connected-device experiences',
        'Built image-processing capabilities that improved application functionality and the end-user experience',
        'Created a conversational chatbot using Dialogflow to make user interactions more accessible and engaging',
      ],
    ),
  ];

  static const List<Award> awards = [
    Award(
      'Hall of Fame Award 2025',
      'Recognized for impactful contributions & exceptional performance throughout 2024.',
    ),
    Award(
      'Q3 Department Award 2024',
      'Outstanding contributions & impactful performance in Q3 2024.',
    ),
    Award(
      '7× Monthly Associate Recognitions',
      'Consistent exceptional performance & dedication.',
    ),
    Award(
      'CEO Recognition — Okta Flutter Plugin',
      'Recognized by Cognizant CEO Ravi Kumar — plugin adopted across multiple Flutter projects.',
    ),
  ];

  static const List<Education> education = [
    Education(
      'Deenbandhu Chhotu Ram University',
      'MBA — International Business',
      '2019 – 2021 · CGPA 5.95',
    ),
    Education(
      'Deenbandhu Chhotu Ram University',
      'B.Tech — Computer Science Engineering',
      '2014 – 2018 · 7.41',
    ),
    Education(
      'Bright Scholar Senior Secondary School',
      '12th CBSE — 86.2%',
      '2014',
    ),
    Education(
      'Bright Scholar Senior Secondary School',
      '10th CBSE — 9.2 CGPA',
      '2012',
    ),
  ];

  static const List<String> certifications = [
    'Targeted Selection Interview Techniques — 2024',
    'Flutter 101 — Cognizant, 2023',
    'iOS 101 — Cognizant, 2022',
    'Native Android Application Development — APSMiND, 2016',
    'C/C++ Programming — MexCom, 2010',
  ];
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
