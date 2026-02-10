# VoyageFlow - Flutter Travel App with Clean Architecture

## Project Overview
VoyageFlow is a mobile-responsive web application built with Flutter Web following Clean Architecture principles. The app runs in mobile browsers (iOS Safari & Android Chrome) and includes itinerary management, expense tracking, currency conversion, and translation services.

## Core Features
1. ✅ Itinerary Management - Create, edit, and manage travel plans
2. ✅ Google Maps Navigation Integration - Direct navigation to destinations
3. ✅ Google Translate Shortcut - Quick access to translation services
4. ✅ Multi-currency Expense Tracker - Track expenses in multiple currencies
5. ✅ Live Exchange Rate Converter - Real-time currency conversion with API

## Architecture
- **Clean Architecture** with three layers:
  - **Presentation Layer** - UI pages, widgets, and BLoC state management
  - **Domain Layer** - Business entities, repository interfaces, and use cases
  - **Data Layer** - Data sources (local/remote), models, and repository implementations

## Technology Stack
- **Framework**: Flutter SDK (>=3.0.0)
- **UI**: Material 3 Design System
- **State Management**: flutter_bloc (^8.1.3)
- **Dependency Injection**: get_it (^7.6.4)
- **Networking**: dio (^5.4.0), http (^1.1.2)
- **Maps**: google_maps_flutter (^2.5.3)
- **URL Handling**: url_launcher (^6.2.2)
- **Local Storage**: shared_preferences (^2.2.2), sqflite (^2.3.0)
- **Utilities**: intl (^0.18.1), equatable (^2.0.5)

## Project Structure
```
lib/
├── core/                          # Core functionality
│   ├── constants/
│   │   └── api_constants.dart     # API keys and URLs
│   ├── errors/
│   │   └── failures.dart          # Error handling
│   ├── usecases/
│   │   └── usecase.dart           # Base use case interface
│   └── utils/
│       └── helpers.dart           # Helper functions
├── features/                       # Feature modules
│   ├── itinerary/                 # Itinerary management
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       └── widgets/
│   ├── expenses/                  # Expense tracking
│   ├── exchange_rate/             # Currency conversion
│   ├── maps/                      # Maps service
│   └── translator/                # Translation service
├── injection_container.dart       # DI setup
└── main.dart                      # App entry point
```

## Completed Implementation
- [x] ✅ Project structure created
- [x] ✅ Clean Architecture folders setup
- [x] ✅ Core layer implementation (errors, constants, use cases)
- [x] ✅ Itinerary feature (complete with BLoC)
- [x] ✅ Expense tracker feature (entities, repositories)
- [x] ✅ Exchange rate feature (with API integration)
- [x] ✅ Maps service (Google Maps navigation)
- [x] ✅ Translator service (Google Translate integration)
- [x] ✅ Dependency injection setup
- [x] ✅ Material 3 UI implementation
- [x] ✅ Main app with navigation
- [x] ✅ Android configuration
- [x] ✅ iOS configuration
- [x] ✅ Test cases
- [x] ✅ Documentation

## Setup Instructions

### Prerequisites
1. Install Flutter SDK (>=3.0.0)
2. Chrome browser for development
3. (Optional) Exchange Rate API for currency conversion

### Configuration Steps
1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run in development mode**:
   ```bash
   flutter run -d chrome
   # or for mobile testing:
   flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0
   ```

3. **Build for production**:
   ```bash
   flutter build web
   ```

4. **Deploy**:
   - Deploy the `build/web` folder to any static hosting
   - Recommended: Firebase Hosting, Netlify, or GitHub Pages

## Features Overview

### 1. Itinerary Management
- Add/edit/delete travel itineraries
- Set start and end dates
- Add location with coordinates
- Navigate to destinations using Google Maps

### 2. Expense Tracker
- Record expenses in multiple currencies
- Categorize expenses
- View expense history

### 3. Exchange Rate Converter
- Real-time exchange rates from API
- Convert between multiple currencies
- Support for USD, EUR, JPY, TWD, CNY, KRW, THB

### 4. Maps Integration
- Open Google Maps for navigation
- Direct navigation to itinerary locations

### 5. Translator
- Quick access to Google Translate
- Pre-fill text for translation
- Support for multiple target languages

## Development Guidelines

### Adding New Features
1. Create feature folder in `lib/features/`
2. Implement domain layer (entities, repositories, use cases)
3. Implement data layer (data sources, models, repository implementations)
4. Implement presentation layer (pages, widgets, BLoC)
5. Register dependencies in `injection_container.dart`

### State Management Pattern
- Use BLoC pattern for all features
- Events represent user actions
- States represent UI states
- Business logic stays in BLoC

### Testing
Run tests with:
```bash
flutter test
```

## Important Notes
1. **Platform**: This is a mobile web application, not a native app
2. **Browser Support**: Optimized for iOS Safari and Android Chrome
3. **Storage**: Uses browser localStorage for data persistence
4. **PWA Ready**: Can be configured as Progressive Web App
5. **Exchange Rate API**: Free tier has request limits
6. **HTTPS**: Required for production deployment to access certain browser features

## Troubleshooting

### Flutter not found
Install Flutter SDK and add to PATH

### Build errors
```bash
flutter clean
flutter pub get
flutter run
```

### API key issues
Verify keys are correctly set in all configuration files

## Next Steps for Production
- [ ] Implement SQLite for local data persistence
- [ ] Add user authentication
- [ ] Implement cloud sync
- [ ] Add offline mode
- [ ] Implement proper error handling UI
- [ ] Add analytics and crash reporting
- [ ] Implement proper theming and customization
- [ ] Add more currency support
- [ ] Implement expense charts and statistics
- [ ] Add photo uploads for itineraries

## Contributing
Follow Clean Architecture principles and maintain consistent code style.

## License
MIT License
