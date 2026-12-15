# GlobaLink

> A social discovery and language exchange application built with Flutter.

## Overview

GlobaLink is a Flutter application for meeting people who share the same interests, vibes and languages. It combines swipe-based discovery, conversations, friendships and language exchange in five main tabs.

The project is a front-end prototype: profiles, conversations and sign-in are simulated with local sample data, and no remote service is connected.

## Project Objectives

- Help people connect across languages and cultures.
- Encourage language exchange through compatible profiles.
- Offer an engaging, animated discovery experience.
- Demonstrate a complete social application interface in Flutter.

## Features

### Discovery

- Swipe deck with like, pass and Super Like actions
- Filters for gender, age, distance, vibe, language and country
- Spotlight tab for highlighted profiles

### Social

- Conversation list with filters and favourites
- Chat detail screen
- Friends tab with requests and online status

### Profile and Settings

- Profile editing with a completion score and photo grid
- Photo viewer with deletion
- Location screen based on the device position
- Privacy, account and legal settings

### Presentation

- Animated splash screen
- Animated background gallery available from the demo route

## Technologies Used

| Technology | Usage |
|---|---|
| Flutter | Cross-platform UI framework (Material Design) |
| Dart `^3.6.1` | Programming language |
| flutter_card_swiper | Swipeable profile deck |
| geolocator and geocoding | Device position and place names |
| google_fonts | Inter typography |

`google_sign_in`, `provider`, `lottie`, `image_picker`, `cached_network_image`, `intl`, `shared_preferences` and `url_launcher` are also declared in `pubspec.yaml` but are not imported by the current code.

## UI/UX Design

The interface uses a vibrant modern palette of indigo `#6366F1`, pink `#EC4899`, violet `#8B5CF6` and green `#10B981`, set in the Inter typeface. Custom-painted particles, geometric shapes and waves bring the backgrounds to life. Interface text currently mixes English and French.

## Project Architecture

The application follows a simple layered layout: constants, data models, screens and shared widgets. Navigation uses named routes for authentication, location, the main tabs and the background demo. Screens hold their own state and sample data.

## Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart `^3.6.1`
- Android Studio, Xcode or Chrome, depending on the target platform
- Git

### Setup

```bash
git clone https://github.com/dhiasaied/GlobaLink.git
cd GlobaLink/GlobaLink
flutter pub get
```

## Getting Started

List the available devices, then launch the app:

```bash
flutter devices
flutter run
```

Run it in the browser:

```bash
flutter run -d chrome
```

Create release builds:

```bash
flutter build apk --release   # Android
flutter build web --release   # Web
```

Check the code with the static analyzer:

```bash
flutter analyze
```

## Project Structure

```text
GlobaLink/
├── assets/images/  # Friend, profile and story pictures
├── lib/constants/  # Colours, texts and shared values
├── lib/models/     # User, chat, match, friendship and filter models
├── lib/screens/    # Application screens and tabs
├── lib/widgets/    # Animated backgrounds and reusable components
├── lib/main.dart   # Entry point and routes
├── DEMO.md         # Demonstration notes
└── test/           # Automated tests
```

## Configuration

No API key is needed to run the prototype. Device location requires the user to grant permission on the target platform. Enabling real Google sign-in would require platform credentials and code integration.

## Screenshots & Preview

Screenshots have not been added to this repository yet. To preview the project, run it locally as described in [Getting Started](#getting-started).

## Video Presentation

No video presentation is currently available for this project.

## Performance & Optimization

- Long lists are built lazily with `ListView.builder`.
- Animation controllers are disposed with their screens.
- Profile pictures are bundled locally and need no network access.

## Responsive Design

Safe areas, flexible layouts and media queries adapt the interface to different screen sizes. The design is primarily intended for mobile devices.

## Security

Google sign-in is simulated and no personal data is sent to a server. Location access depends on the permission granted by the user. Premium options are interface elements only and process no payment.

## Future Improvements

- Integrate real authentication and user accounts.
- Connect profiles, matches and messages to a back end.
- Add live message translation.
- Complete the localisation of the interface.
- Add reporting and moderation tools.

## Author

**Dhia Eddine Saied** - Full Stack Developer and UI/UX Designer

- GitHub: [@dhiasaied](https://github.com/dhiasaied)
- LinkedIn: [saied-dhia](https://www.linkedin.com/in/saied-dhia/)
- TikTok: [@devdhia](https://www.tiktok.com/@devdhia)

## License

© Dhia Eddine Saied — All Rights Reserved.
