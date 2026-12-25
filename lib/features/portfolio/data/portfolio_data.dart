import '../domain/entities/portfolio_entities.dart';

/// Single source of truth for the portfolio's static content.
class PortfolioData {
  static const String name = 'SHUBHAM SINGHAL';
  static const String role = 'Mobile Engineering Specialist';
  static const String tagline =
      '8+ years forging high-impact cross-platform apps & mobile SDKs with Flutter, Swift & Kotlin.';

  static const String bio =
      'I build dependable, intuitive mobile products and SDKs, combining cross-platform and native engineering with Flutter, Swift, and Kotlin. '
      'Across 8+ years in fintech, insurance, e-commerce, logistics, and healthcare, I have turned complex product requirements into accessible, polished digital experiences. '
      'My contributions have been recognised with the Hall of Fame Award (2025), alongside recognition from the UK CEO and Cognizant CEO.';

  static const List<ImpactHighlight> impactHighlights = [
    ImpactHighlight(
      'Hall of Fame Award · 2025',
      'Recognised for impactful contributions and exceptional performance throughout 2024; also received the Q3 Department Award.',
      Icons.emoji_events_outlined,
    ),
    ImpactHighlight(
      'Cognizant CEO Recognition',
      'Designed and developed a native-backed Okta Flutter plugin that was adopted across multiple Flutter projects.',
      Icons.verified_outlined,
    ),
    ImpactHighlight(
      'Tide UK CEO Recognition',
      'Received direct recognition for improving profile performance, with feedback describing the experience as roughly 2× faster. This was not a formally benchmarked measurement.',
      Icons.speed_rounded,
    ),
    ImpactHighlight(
      '7× Monthly Associate Recognition',
      'Recognised across seven consecutive months for consistent performance and contribution.',
      Icons.workspace_premium_outlined,
    ),
  ];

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
    SkillGroup('AI & Developer Tools', [
      'Claude Code',
      'Cursor',
      'GitHub Copilot',
      'AI-Assisted Software Development',
      'AI-Driven SDLC',
      'Prompt Engineering',
    ]),
    SkillGroup('Conversational UI', ['Dialogflow', 'Chatbot']),
  ];

  static const List<Project> projects = [
    Project(
      name: 'Bread Partners SDK',
      description: 'Designed UI components & WebView-based flows for in-app credit applications and purchases. Shipped as Android SDK, CocoaPods SDK & Swift Package Manager SDK.',
      tags: ['Android SDK', 'CocoaPods', 'SPM', 'FinTech'],
      highlight: 'Millions in new revenue',
      links: [
        ProjectLink(
          'Android SDK',
          'https://github.com/bppub/breadfinancial-brand-partners-android',
        ),
        ProjectLink(
          'CocoaPods',
          'https://github.com/bppub/breadfinancial-brand-partners-ios',
        ),
        ProjectLink(
          'Swift Package',
          'https://github.com/bppub/breadfinancial-brand-partners-ios-swift',
        ),
      ],
    ),
    Project(
      name: 'HTH GeoBlue',
      description: 'Optimized for inclusive use - from finding doctors to submitting claims. Built a native Okta Flutter plugin enabling secure global healthcare services. Full TalkBack & VoiceOver support.',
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
      description: 'Published reusable widget package on pub.dev - easy integration for widget creation.',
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

  /// Company logo URLs used by the Experience section.
  /// Replace these placeholder URLs with the final hosted logo assets.
  static const Map<String, String> companyLogoUrls = {
    'Tide': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTbd4C3qIn0T8bMTw5_hdspHDylk_ng_WfrietmUDwL0YdIhbYGQjcXKEn&s=10',
    'Bread Financial': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaVYWLf7kyp_UaPkWwX6pbUCcSzwAeiMgR9rkq856ksg&s=10',
    'Cognizant': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGn90XCq5BrWiT2A_nBiq8ceucc9dF1U7f8Ug6qk1QmQ&s=10',
    'Algoworks': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLduj_gT6kPhqcu-Nxri_0xJQ6j7qqLs6xMc3kzweK0Q&s=10',
    'iWebServices': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMPWM7OZ7dgW2Xx11lg-pEnna-c5eIILTfv1Z27Xz20w&s=10',
  };

  static const String defaultCompanyLogoUrl =
      'https://example.com/company-logos/company.png';

  static const List<Experience> experiences = [
    Experience(
      company: 'Tide',
      role: 'Engineer, Mobile - 3',
      period: '01 Sep 2025 - 06 Feb 2027',
      location: 'Delhi (Remote)',
      achievements: [
        'Led the implementation and rollout of UPI Payments across all billing flows, expanding payment capabilities.',
        'Built & Deployed the Multi-Payment Page, enabling a seamless billing experience with multiple payment options.',
        'Delivered Business Phone Number (eSIM) capabilities, including provisioning, number porting, and Data Boost.',
        'Worked on Subscription features, including Plan Upgrades & Downgrades, enhancing subscription management.',
        'Leveraged Backend-for-Frontend (BFF) services to deliver dynamic Server-Driven UI (SDUI) and remotely configurable content.',
        'Contributed to BFF and MPO implementation, supporting scalable backend integration and flexible payment experiences.',
        'Adopted an AI-driven SDLC approach, integrating AI-assisted workflows into day-to-day software development.',
        'Leveraged Claude Code and Cursor to accelerate development, streamline refactoring, and improve engineering productivity.',
        'Collaborated with cross-functional teams to deliver scalable, high-quality mobile billing solutions.'
      ],
    ),
    Experience(
      company: 'Bread Financial',
      role: 'Engineer 3',
      period: '01 Jul 2025 - 31 Aug 2025',
      location: 'Bangalore (Remote)',
      achievements: [
        'Provided Technical Leadership and Architectural Oversight across multiple iOS and Android mobile teams.',
        'Acted as the Gatekeeper for the Mobile Codebase, ensuring engineering quality, consistency, and scalability.',
        'Served as the Escalation Point for High-Priority Issues that required deeper technical investigation beyond individual team engineers.',
        'Led Mentoring and Onboarding of engineers, serving as a Go-to Expert for System Architecture, Application Flows, and Integration Patterns.',
        'Addressed critical Technical Debt to improve the CI/CD Process and enhance Development Efficiency.',
      ],
    ),
    Experience(
      company: 'Bread Financial',
      role: 'Engineer 2',
      period: '25 Sep 2023 - 30 Jun 2025',
      location: 'Bangalore (Remote)',
      achievements: [
        'Solely Developed and Delivered a High-Impact Mobile SDK across iOS and Android, enabling new revenue streams. Built the iOS SDK using Swift, UIKit, and SwiftUI, distributed through CocoaPods and Swift Package Manager; built the Android SDK using Kotlin, Jetpack Compose, and XML-based UI, distributed through Maven Central.',
        'Received the Hall of Fame Award (2025) for exceptional contributions throughout 2024, along with the Q3 Department Award (2024) and 7 Consecutive Monthly Associate Recognitions for consistent performance and dedication.',
        'Spearheaded Solution Documentation and Feature Requirements, translating functional needs into technical solutions and supporting seamless integration of new mobile application features.',
        'Established Comprehensive Mobile Development Guidelines covering Engineer Onboarding, Coding Standards, Git Pre-PR Checklists, Deployment Workflows, and Team Collaboration Processes, ensuring consistency across development teams.',
        'Led and Supervised Mobile Releases across iOS and Android, ensuring streamlined deployments and consistent delivery.',
        'Fostered Cross-Team Collaboration to maintain operational excellence, coordinate engineering efforts, and meet project timelines.',
        'Contributed to Mobile Developer Hiring and earned certification in Targeted Selection Interview techniques.'
      
      ],
    ),
    Experience(
      company: 'Cognizant',
      role: 'Associate Project',
      period: '22 Oct 2021 - 22 Sep 2023',
      location: 'Noida',
      achievements: [
        'Received CEO Ravi Kumar\'s Recognition for designing and developing a Native-Backed Okta Flutter Plugin, which was subsequently adopted across multiple Flutter projects at Cognizant.',
        'Trained 50+ Associates in Flutter development, ranging from Entry-Level Engineers to Senior Architects, strengthening Flutter expertise across the organization.',
        'Led the Release of Multiple Mobile Applications for a single client across iOS and Android, ensuring smooth deployments and compliance with platform guidelines.',
        'Authored High-Level Design (HLD) and Low-Level Design (LLD) Documents to define technical solutions and streamline the integration of new features.',
        'Contributed to Mobile Developer Hiring by participating in recruitment processes.'
      ],
    ),
    Experience(
      company: 'Algoworks',
      role: 'Software Developer',
      period: '25 Feb 2019 - 20 Oct 2021',
      location: 'Noida',
      achievements: [
        'Trusted to revive delayed projects, successfully bringing them back on track through strategic planning, execution and effective coordination to achieve timely delivery.',
        'Led and managed teams of junior Flutter developers across multiple projects, ensuring smooth execution, team coordination and timely completion.',
        'Delivered multiple iOS and Android applications to their respective app stores, ensuring platform compliance and seamless release cycles.',
        'Provided accurate project estimates for hybrid and native mobile applications, supporting effective resource allocation and realistic project timelines.',
        'Contributed to technical recruitment by conducting interviews for mobile engineering candidates and assisting in backend engineer hiring.',
      ],
    ),
    Experience(
      company: 'iWebServices',
      role: 'Software Engineer',
      period: '11 Jun 2018 - 15 Feb 2019',
      location: 'Noida',
      achievements: [
        'Specialized in Native Android Application Development across multiple projects, implementing Bluetooth Low Energy (BLE) Integrations for connected-device functionality.',
        'Developed Image Processing Solutions to enhance application capabilities and improve user experience.',
        'Built a Chatbot using Dialogflow, improving user interactions and engagement.',
      ],
    ),
  ];

  static const List<Recommendation> recommendations = [
    Recommendation(
      name: 'Branislav Stojkovic',
      designation: 'Senior Engineering Lead',
      date: 'December 15, 2026',
      context: 'Managed Shubham directly',
      profileUrl: 'https://www.linkedin.com/in/branislav-stojkovic/',
      photoUrl:
          'https://media.licdn.com/dms/image/v2/D4D03AQGXMWFTGUZU9A/profile-displayphoto-scale_100_100/B4DaF3fRu7GUAY-/0/1793006052405?e=1799884800&v=beta&t=o1nx7ZJvn2joibMuKP6sJD6PPq4McNDwdyl3Cd1CLds',
      text:
          'Had a pleasure of working directly with Shubham at Tide. During that time he demonstrated good technical skills and high level of professionalism and team-work. He completed his tasks on time and communicated with the rest of the team effectively. He handled ambiguity well and adapted to change when necessary.',
    ),
    Recommendation(
      name: 'Eric Narvaez',
      designation: 'Senior Software Engineering Manager - Mobile Build and Support',
      date: 'August 29, 2025',
      context: 'Managed Shubham directly',
      profileUrl: 'https://www.linkedin.com/in/eric-narvaez/',
      photoUrl:
          'https://media.licdn.com/dms/image/v2/C4E03AQGNuhnqcLqk8w/profile-displayphoto-shrink_100_100/profile-displayphoto-shrink_100_100/0/1610840011072?e=1799884800&v=beta&t=cabpg4IsuX9jWV3dnYNreP1ZNBfqN-6-Fd7KsXpToiA',
      text:
          'Shubham was a fantastic asset to the Mobile Software Engineering team while at Bread Financial. He was a team player from day one all the way until a project was completed. His progression within the organization speaks for itself, and he was a "go-to" person for many Software Engineers to get insights on new ideas, integrations, and implementation approaches.\n\n'
          'He is someone who serves for the betterment of the Software Engineering teams, even if it goes beyond a normal workday\'s set of hours. He is focused, driven, and delivers on what he commits to. He takes on new challenges head-first and keeps bigger picture items in mind, such as Architecture and multi-channel impact.\n\n'
          'Shubham can lead a team effectively, with a great culture-building stride in his approach. Any team that he is leading will be well-positioned to be successful in their endeavors.',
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
      'CEO Recognition - Okta Flutter Plugin',
      'Recognized by Cognizant CEO Ravi Kumar - plugin adopted across multiple Flutter projects.',
    ),
  ];

  static const List<Education> education = [
    Education(
      'Deenbandhu Chhotu Ram University',
      'MBA - International Business',
      '2019 - 2021 · CGPA 5.95',
    ),
    Education(
      'Deenbandhu Chhotu Ram University',
      'B.Tech - Computer Science Engineering',
      '2014 - 2018 · 7.41',
    ),
    Education(
      'Bright Scholar Senior Secondary School',
      '12th CBSE - 86.2%',
      '2014',
    ),
    Education(
      'Bright Scholar Senior Secondary School',
      '10th CBSE - 9.2 CGPA',
      '2012',
    ),
  ];

  static const List<String> certifications = [
    'Targeted Selection Interview Techniques - 2024',
    'Flutter 101 - Cognizant, 2023',
    'iOS 101 - Cognizant, 2022',
    'Native Android Application Development - APSMiND, 2016',
    'C/C++ Programming - MexCom, 2010',
  ];
}
