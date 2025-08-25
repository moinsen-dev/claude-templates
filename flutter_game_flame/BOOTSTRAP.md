# Flutter Flame Game Engine Template

A comprehensive Flutter game development template built with Flame game engine, Flutter Bloc state management, and feature-based architecture. This template provides a production-ready foundation for building cross-platform 2D games with clean architecture principles, persistent storage, and comprehensive game systems.

## Features

- **Flame Game Engine**: Complete 2D game engine with component-based architecture and game loop
- **Cross-Platform Support**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **State Management**: Flutter Bloc for predictable state management with flame_bloc integration
- **Feature-Based Architecture**: Clean separation of concerns with domain-driven design
- **Database Persistence**: SQLite integration for player progress, scores, and statistics
- **Gameplay Systems**: Complete foundation for player management, level progression, and game mechanics
- **Inventory Management**: Comprehensive item and inventory system with persistence
- **Achievement System**: Unlockable achievements with progress tracking
- **Settings Management**: Game settings with SharedPreferences integration
- **Audio Integration**: Sound effects and background music support
- **Testing Framework**: Comprehensive unit, widget, and integration testing setup
- **Code Quality**: Analysis options, linting rules, and formatting configuration
- **Asset Management**: Organized asset structure for sprites, audio, and data files

## Dependencies

- flame
- flame_bloc
- flame_audio
- flutter_bloc
- equatable
- sqflite
- shared_preferences
- path_provider
- flutter_dotenv
- uuid
- json_annotation
- json_serializable
- mocktail
- flutter_test
- build_runner

## Tools

- Flame for 2D game engine and component system
- Flutter Bloc for state management architecture
- SQLite for persistent data storage
- SharedPreferences for settings management
- JSON serialization for data persistence
- Comprehensive testing with mocks and fixtures
- Static analysis and code formatting
- Asset pipeline for game resources

## Setup

Initialize Flutter project:
```bash
flutter create --platforms=android,ios,web,linux,macos,windows .
```

Install dependencies:
```bash
flutter pub add flame flame_bloc flame_audio flutter_bloc equatable sqflite shared_preferences path_provider flutter_dotenv uuid
flutter pub add --dev json_annotation json_serializable build_runner mocktail flutter_test
```

Generate code and build:
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Run the game:
```bash
flutter run
```

Run tests:
```bash
flutter test
flutter test integration_test/
```

Build for platforms:
```bash
flutter build apk --release
flutter build ios --release
flutter build web --release
flutter build linux --release
flutter build macos --release
flutter build windows --release
```