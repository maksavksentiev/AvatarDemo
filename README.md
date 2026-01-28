# Avatar Demo - Flutter Filtering App

Flutter app with avatar filtering by three parameters: Age, Gender, Pose. Implemented using two state-management approaches: **GetX/Provider** and **BLoC**.

## Project structure

```
lib/
├── models/              # Data models
│   ├── avatar.dart      # Avatar model + enums (Gender, AgeRange, Pose)
│   ├── filter_state.dart # Filter state
│   └── filter_type.dart # Filter type enum
├── data/                # Data repository
│   ├── avatar_repository_interface.dart # Repository interface
│   └── avatar_repository.dart           # Repository implementation
├── core/                # Core functionality
│   ├── di/
│   │   └── service_locator.dart        # Dependency injection setup
│   └── errors/
│       └── failures.dart                # Error types
├── widgets/             # Shared widgets
│   ├── avatar_card.dart
│   ├── empty_state.dart
│   ├── filter_chip.dart
│   └── filter_modal.dart
├── utils/               # Utilities
│   ├── app_fonts.dart   # Font constants
│   ├── filter_utils.dart
│   └── logger.dart      # Logging utility
├── l10n/                # Localization
│   └── app_localizations.dart
├── getx/                # GetX implementation
│   ├── avatar_controller.dart
│   └── pages/
│       └── avatar_page_getx.dart
├── provider/            # Provider implementation
│   ├── avatar_provider.dart
│   └── pages/
│       └── avatar_page_provider.dart
├── bloc/                # BLoC implementation
│   ├── avatar_bloc.dart
│   ├── avatar_event.dart
│   ├── avatar_state.dart
│   └── pages/
│       └── avatar_page_bloc.dart
└── main.dart            # Entry point

test/
├── data/
│   └── avatar_repository_test.dart
├── getx/
│   └── avatar_controller_test.dart
├── provider/
│   └── avatar_provider_test.dart
└── bloc/
    └── avatar_bloc_test.dart
```

## Features

### Functionality
- ✅ Avatar list as a grid (3 columns)
- ✅ Filtering by Gender (Men, Women)
- ✅ Filtering by Age (18-24, 25-39, 40-64, 65+)
- ✅ Filtering by Pose (Standing, Sitting, Selfie, Car selfie, Walking)
- ✅ Combined filtering (all filters work together)
- ✅ Reset filters via the [X] button
- ✅ "No results" state when nothing matches
- ✅ Visual indication of active filters

### Architecture

#### GetX Implementation
- Uses `GetX` for state management
- `AvatarController` owns state and filtering logic
- Reactive updates via `Obx` widgets

#### Provider Implementation
- Uses `Provider` for state management
- `AvatarProvider` extends `ChangeNotifier`
- Updates via `Consumer` widgets

#### BloC Implementation
- Uses `flutter_bloc` for state management
- Clear separation into Events, States, and Bloc
- Event-driven architecture following the BLoC pattern

### Shared components
- **AvatarCard**: Avatar card UI
- **FilterChip**: Filter pill/button with active state indication
- **FilterModal**: Bottom sheet modal for selecting filters
- **EmptyState**: "No results" UI

## Setup & run

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

3. On the home screen choose one implementation:
   - GetX Implementation
   - Provider Implementation
   - BloC Implementation

## Technical details

### State Management Patterns

**GetX:**
- Simple and lightweight approach
- Minimal boilerplate
- Built-in navigation

**Provider:**
- Official Flutter team approach
- Easy to test
- Great for mid-sized apps

**BloC:**
- Most scalable approach
- Clear separation of responsibilities
- Ideal for larger apps
- Easy to test and diagnose

### Filtering
Filtering uses an AND rule: an avatar must match **all** selected filters. If a filter group is empty, it is ignored.

## Dependencies

### State Management
- `get: ^4.6.6` - GetX state management
- `provider: ^6.1.1` - Provider state management
- `flutter_bloc: ^8.1.3` - BLoC state management
- `equatable: ^2.0.5` - Value equality for models

### Architecture & Infrastructure
- `get_it: ^7.6.4` - Dependency injection
- `logger: ^2.0.2` - Logging framework
- `cached_network_image: ^3.3.1` - Image caching
- `intl: ^0.19.0` - Internationalization
- `flutter_localizations` - Flutter localization support

### Development
- `mockito: ^5.4.4` - Mocking for tests
- `build_runner: ^2.4.7` - Code generation for mocks
- `flutter_lints: ^3.0.0` - Linting rules

## Architecture Features

### Dependency Injection
The project uses `get_it` for dependency injection, allowing for:
- Easy testing with mock dependencies
- Loose coupling between components
- Centralized dependency management

### Error Handling
- Comprehensive error handling in all state management approaches
- Custom error types (`DataFailure`, `NetworkFailure`, `CacheFailure`)
- Error states displayed to users

### Logging
- Centralized logging using the `logger` package
- Log levels: debug, info, warning, error
- Configurable log levels for different environments

### Image Caching
- Images are cached using `cached_network_image`
- Placeholder and error widgets for better UX
- Automatic cache management

### Internationalization (i18n)
- Support for English and Ukrainian
- Localized strings for all UI elements
- Easy to extend to additional languages

## Testing

### Running Tests

1. Generate mock files (first time only):
```bash
flutter pub run build_runner build
```

2. Run all tests:
```bash
flutter test
```

3. Run specific test file:
```bash
flutter test test/data/avatar_repository_test.dart
```

### Test Coverage

- ✅ Repository tests (`test/data/avatar_repository_test.dart`)
- ✅ GetX controller tests (`test/getx/avatar_controller_test.dart`)
- ✅ Provider tests (`test/provider/avatar_provider_test.dart`)
- ✅ BloC tests (`test/bloc/avatar_bloc_test.dart`)

All tests use mocks for dependencies, ensuring isolated unit testing.

## Font Usage Restrictions

### Italian Plate No2 Expanded Font Family

This project includes the **Italian Plate No2 Expanded** font family located in `lib/resources/fonts/`.

**⚠️ Important License Restrictions:**

- **Commercial Use**: This font may be subject to licensing restrictions. Please verify the license terms before using in commercial projects.
- **Redistribution**: Font files are included for demonstration purposes only. Do not redistribute the font files separately without proper licensing.
- **Attribution**: If required by the font license, proper attribution must be included in your application.

**Before using this project in production:**

1. **Verify License**: Check the license terms for "Italian Plate No2 Expanded" font family
2. **Obtain License**: If commercial use requires a license, obtain the appropriate license from the font creator/distributor
3. **Replace Font**: If you don't have proper licensing, replace the font with a suitable alternative (e.g., open-source fonts like Roboto, Open Sans, or Inter)

**To replace the font:**

1. Update `pubspec.yaml` to remove or replace the font family declaration
2. Update `lib/utils/app_fonts.dart` with the new font name
3. Update `lib/main.dart` to use the new font family in `ThemeData`

**Recommended Open-Source Alternatives:**
- Roboto (Apache License 2.0)
- Open Sans (Apache License 2.0)
- Inter (SIL Open Font License 1.1)
- Poppins (SIL Open Font License 1.1)