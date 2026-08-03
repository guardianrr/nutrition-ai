# Nutrition App

AI Nutrition Companion - Production-ready Flutter application built with Clean Architecture.

## Tech Stack

- **Framework**: Flutter 3.24.0 (Stable)
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **Networking**: Dio + Retrofit
- **Backend**: Supabase (Auth, Database, Storage, Edge Functions)
- **Subscriptions**: RevenueCat
- **Push Notifications**: Firebase Cloud Messaging
- **Crash Reporting**: Firebase Crashlytics
- **Analytics**: PostHog
- **Code Generation**: Freezed, build_runner
- **Environment Management**: flutter_dotenv

## Architecture

This project follows **Clean Architecture** with feature-first organization:

```
lib/
├── core/                    # Shared core functionality
│   ├── config/             # App configuration
│   ├── constants/          # App constants
│   ├── error/              # Error handling & failures
│   ├── network/            # Networking layer
│   ├── theme/              # App theming
│   └── router/             # Navigation configuration
├── shared/                 # Cross-feature services
│   ├── analytics/          # PostHog analytics
│   ├── auth/               # Authentication service
│   ├── firebase/           # Firebase services
│   ├── notifications/      # Push notifications
│   ├── purchases/          # RevenueCat integration
│   └── supabase/           # Supabase services
├── features/               # Feature modules
│   ├── auth/               # Authentication
│   ├── onboarding/         # User onboarding
│   ├── home/               # Home dashboard
│   ├── meal_capture/       # Meal capture
│   ├── meal_history/       # Meal history
│   ├── daily_summary/      # Daily nutrition summary
│   ├── premium/            # Premium subscription
│   └── settings/           # App settings
│   └── [feature]/
│       ├── presentation/   # UI layer
│       ├── application/    # Use cases
│       ├── domain/         # Business logic
│       └── infrastructure/  # External dependencies
└── l10n/                   # Localization files
```

Each feature follows Clean Architecture layers:
- **Presentation**: Widgets, controllers, state management
- **Application**: Use cases, business logic orchestration
- **Domain**: Entities, value objects, repository interfaces
- **Infrastructure**: Repository implementations, external services

## Getting Started

### Prerequisites

- Flutter SDK 3.24.0 or higher
- Dart 3.4.0 or higher
- A Supabase project
- A Firebase project
- A RevenueCat project
- A PostHog project

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd nutrition_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up environment variables:
```bash
cp .env.example .env.dev
# Edit .env.dev with your actual values
```

4. Generate code (if using Freezed/Retrofit):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. Run the app:
```bash
flutter run --dart-define=ENV=dev
```

### Environment Variables

Copy `.env.example` to `.env.dev` (development) or `.env.prod` (production) and configure:

- `SUPABASE_URL`: Your Supabase project URL
- `SUPABASE_ANON_KEY`: Your Supabase anon key
- `REVENUECAT_API_KEY`: Your RevenueCat API key
- `FIREBASE_API_KEY`: Your Firebase API key
- `FIREBASE_APP_ID`: Your Firebase app ID
- `FIREBASE_MESSAGING_SENDER_ID`: Your Firebase messaging sender ID
- `FIREBASE_PROJECT_ID`: Your Firebase project ID
- `POSTHOG_API_KEY`: Your PostHog API key
- `API_BASE_URL`: Your API base URL
- `ENABLE_ANALYTICS`: Enable/disable analytics (true/false)
- `ENABLE_CRASHLYTICS`: Enable/disable crashlytics (true/false)
- `ENABLE_PUSH_NOTIFICATIONS`: Enable/disable push notifications (true/false)

## Development

### Code Generation

This project uses code generation for:
- Freezed (immutable models)
- Riverpod (state management)
- Retrofit (API clients)
- JSON serialization

Run code generation after modifying models or API interfaces:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch for changes during development:
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Linting

The project uses strict linting rules. Run:
```bash
flutter analyze
```

Format code:
```bash
flutter format .
```

### Testing

Run unit tests:
```bash
flutter test
```

Run integration tests:
```bash
flutter test integration_test/
```

## CI/CD

GitHub Actions is configured for:
- Linting (`flutter analyze`)
- Testing (`flutter test` with coverage)
- Building (`flutter build apk`)

## Architecture Decisions

### Why Flutter?
- Cross-platform (iOS + Android) from a single codebase
- Excellent performance with native compilation
- Rich widget ecosystem and Material Design 3 support
- Strong tooling and hot reload

### Why Riverpod?
- Compile-time safety
- Excellent performance with minimal rebuilds
- Simple and intuitive API
- Better testability compared to other state management solutions

### Why GoRouter?
- Declarative routing
- Deep linking support
- Web support out of the box
- Type-safe navigation

### Why Supabase?
- Open-source Firebase alternative
- Built-in authentication, database, and storage
- Real-time subscriptions
- Edge functions for custom backend logic

### Why Clean Architecture?
- Separation of concerns
- Testability (domain logic independent of frameworks)
- Scalability (easy to add features)
- Maintainability (clear boundaries between layers)

## Feature Status

- [x] Project foundation
- [x] Clean Architecture structure
- [x] State management (Riverpod)
- [x] Navigation (GoRouter)
- [x] Supabase integration
- [x] RevenueCat integration
- [x] Firebase integration (FCM + Crashlytics)
- [x] PostHog analytics
- [x] Environment management
- [x] CI/CD pipeline
- [x] Authentication implementation
  - [x] Email/password authentication
  - [x] Google Sign-In
  - [x] Apple Sign-In
  - [x] Persistent session
  - [x] Form validation
  - [x] Unit tests
  - [x] Widget tests
- [ ] Onboarding implementation
- [ ] Home dashboard implementation
- [ ] Meal capture implementation
- [ ] AI meal analysis implementation
- [ ] Daily summary implementation
- [ ] Premium subscription implementation
- [ ] Settings implementation

## Contributing

1. Create a feature branch from `develop`
2. Make your changes following the architecture guidelines
3. Run tests and linting
4. Submit a pull request to `develop`

## License

Proprietary - All rights reserved
