# Shubham Singhal — Mobile Engineering Portfolio

A responsive, minimal portfolio built with Flutter for the web. It presents my experience, selected projects, technical skills, recognition, education, certifications, and contact details.

## Highlights

- **About:** Overview of my mobile engineering background and the domains I've worked in.
- **Experience:** Career history with role details and achievement summaries. Each role includes a copy control for its achievements.
- **Selected work:** Mobile applications, SDKs, integrations, and published packages, with relevant project links.
- **Skills & tools:** Languages, mobile frameworks, architecture, testing, CI/CD, SDK distribution, APIs, and platform capabilities.
- **Recognition:** Awards and professional recognition.
- **Education & certifications:** Academic background and completed certifications.
- **Contact:** Email, LinkedIn, and GitHub links.
- **Responsive layout:** Adapts to desktop and smaller screens, with touch/trackpad zoom support.

## Built with

- [Flutter](https://flutter.dev/)
- Dart
- Material 3
- [url_launcher](https://pub.dev/packages/url_launcher)

## Getting started

### Prerequisites

Install the Flutter SDK and ensure the Flutter command is available in your terminal.

### Run locally

```bash
git clone https://github.com/shubhamsinghal06/shubham-portfolio.git
cd shubham-portfolio
flutter pub get
flutter run -d chrome
```

You can also run the app on another Flutter-supported target by selecting the appropriate device.

## Build for the web

```bash
flutter build web
```

The generated web build is placed in `build/web`.

## Project structure

```text
lib/
├── data/
│   └── portfolio_data.dart       # Portfolio content and data models
├── sections/
│   └── minimal_portfolio_page.dart
└── main.dart                     # App entry point
web/                              # Web app metadata and hosting assets
```

## Updating portfolio content

Most of the portfolio text and entries are centralized in `lib/data/portfolio_data.dart`. Update the relevant data there to change the profile summary, experience, projects, skills, awards, education, or certifications.

## License

This repository is a personal portfolio. Contact me before reusing its personal content, branding, or assets.
