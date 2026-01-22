# Flutter Boilerplate - Copilot Instructions

## Architecture Overview

This Flutter app uses a **GetX-based MVC architecture** with clean separation of concerns:

- **Modules** (`lib/modules/`): Feature-specific screens (auth, home, splash) with controllers, views, and bindings
- **Core** (`lib/core/`): Shared logic—base classes, network layer (Dio), constants, utils, reusable widgets
- **Data** (`lib/data/`): Data access layer—repositories, local/remote providers, models
- **Services** (`lib/services/`): Global singletons for auth, notifications, storage
- **App** (`lib/app/`): App-wide config—routes, middleware, theme, translations, environment setup

**Key principle**: Controllers (in modules) are injected via GetX bindings and manage reactive state with `.obs` properties.

## Critical Developer Workflows

### Local Development

```bash
# Fetch dependencies
flutter pub get

# Generate code (if using build_runner, freezed, etc.)
flutter pub run build_runner build

# Run on connected device/emulator
flutter run

# Debug build with hot reload
flutter run --debug

# Production build
flutter build apk        # Android
flutter build ios        # iOS
```

### Testing & Analysis

```bash
# Static analysis
flutter analyze

# Run tests
flutter test

# Coverage
flutter test --coverage
```

### Project-Specific Commands

- **Update translations**: Modify `lib/app/translations/app_translations.dart` keys; GetX auto-refreshes with `Get.updateLocale()`
- **Add routes**: Define in `lib/app/routes/app_pages.dart` with bindings; use `Get.toNamed()` for navigation
- **Handle auth middleware**: Add logic to `lib/app/routes/app_middleware.dart` for route guards

## Key Patterns & Conventions

### GetX Dependency Injection (Bindings)

Controllers are lazily instantiated in `lib/app/bindings/initial_binding.dart`:

```dart
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyController());
  }
}
```

Access anywhere with `Get.find<MyController>()`.

### State Management with GetX

Controllers extend `BaseController` (from `lib/core/base/base_controller.dart`):

- Use `.obs` for reactive variables: `final count = 0.obs;`
- Rebuild widgets with `Obx(() => Text(controller.count.toString()))`
- `GetBuilder` for manual refresh control

### Data Layer (Repository Pattern)

- **Repositories** (`lib/data/repositories/`) fetch from providers, expose clean APIs
- **Remote providers** (`lib/data/providers/remote/`) use Dio + `BaseProvider` (GetConnect-based)
- **Local providers** (`lib/data/providers/local/`) handle Hive/SQLite caching
- Models in `lib/data/models/` define data structures

### Network Configuration

- Base URL: `ApiConstants.baseUrl` in `lib/data/providers/remote/api_constants.dart`
- Interceptors: Configure in `lib/core/network/dio_interceptor.dart` for auth headers, logging
- Pretty logging available via `pretty_dio_logger` package

### Module Structure

Each feature module (e.g., `lib/modules/auth/`) contains:

- `controller.dart` — Business logic & state
- `binding.dart` — Dependency injection for this module
- `pages/` or `views/` — UI screens

### Translations

GetX translations use `AppTranslations` (`lib/app/translations/app_translations.dart`):

```dart
// Usage: 'hello'.tr to access translations
Text('hello'.tr)

// Change language: Get.updateLocale(Locale('vi', 'VN'))
```

## File & Directory Reference

| Path                                 | Purpose                                        |
| ------------------------------------ | ---------------------------------------------- |
| `lib/app/app.dart`                   | Main MaterialApp configuration                 |
| `lib/app/routes/app_routes.dart`     | Route name constants                           |
| `lib/app/routes/app_pages.dart`      | Route definitions with middleware              |
| `lib/app/theme/`                     | Material theme configuration                   |
| `lib/core/base/base_controller.dart` | Base controller with `isLoading` state         |
| `lib/core/network/`                  | Dio client, interceptors, API constants        |
| `lib/data/repositories/`             | Repository implementations                     |
| `lib/services/auth_service.dart`     | Global auth service singleton                  |
| `pubspec.yaml`                       | Dependencies (GetX, Dio, Hive, Firebase, etc.) |

## Dependencies to Know

- **GetX** (v4.7.3): State management, routing, dependency injection
- **Dio** (v5.9.0): HTTP client with interceptors
- **Hive** (v2.2.3): Local NoSQL database
- **Flutter Secure Storage**: Secure credential storage
- **Firebase**: Messaging (push notifications), Core
- **Intl** (v0.20.2): Internationalization support
- **Equatable**: Value equality for models

## External Integration Points

- **Firebase** (`ios/Pods/Firebase/`, `android/build.gradle.kts`): Push notifications via `NotificationService`
- **Environment config** (`lib/app/environment/`): Multi-environment support (dev, staging, prod)
- **Secure storage** (`flutter_secure_storage`): Stores auth tokens securely across platform channels

## Notes for AI Agents

1. **Always use GetX patterns**: Don't import StatefulWidget; use `GetBuilder` or `Obx` with controllers
2. **Preserve bindings**: When adding new controllers, register them in `initial_binding.dart` or module-specific bindings
3. **Follow data layer**: API calls go through providers → repositories → controllers (never direct Dio in views)
4. **Check lint rules**: Configured in `analysis_options.yaml` includes `flutter_lints` package
5. **Test coverage**: Place unit tests in `test/` directory; follow repository pattern for mocking
