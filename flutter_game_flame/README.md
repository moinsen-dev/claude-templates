# {{project-name}}

A comprehensive Flutter game built with the Flame game engine, featuring clean architecture, state management, and cross-platform support.

## 🎮 Features

- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Flame Game Engine**: Complete 2D game engine with component-based architecture
- **State Management**: Flutter Bloc for predictable state management
- **Database Persistence**: SQLite for player progress, scores, and statistics
- **Audio System**: Background music and sound effects with volume control
- **Achievement System**: Unlockable achievements with progress tracking
- **Inventory Management**: Complete item and inventory system
- **Level Management**: Progressive level unlocking and completion tracking
- **Settings**: Comprehensive game settings with persistence
- **Testing**: Unit, widget, and integration test framework

## 🏗️ Architecture

This project follows a feature-based clean architecture:

```
lib/
├── core/                  # Core functionality
│   ├── database/         # Database service and configuration
│   ├── models/           # Shared data models
│   ├── services/         # Core services (audio, storage)
│   └── utils/            # Utility functions
├── features/             # Feature modules
│   ├── game/            # Game engine and components
│   ├── player/          # Player management
│   ├── inventory/       # Inventory system
│   ├── achievements/    # Achievement system
│   ├── settings/        # Game settings
│   └── level_management/ # Level progression
├── shared/              # Shared UI components
│   ├── models/          # Shared models
│   ├── themes/          # App theming
│   └── widgets/         # Reusable widgets
└── main.dart            # Application entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.13.0 or higher)
- Dart SDK (3.1.0 or higher)

### Installation

1. **Create the project:**
   ```bash
   flutter create --platforms=android,ios,web,linux,macos,windows .
   ```

2. **Install dependencies:**
   ```bash
   flutter pub add flame flame_bloc flame_audio flutter_bloc equatable sqflite shared_preferences path_provider flutter_dotenv uuid
   flutter pub add --dev json_annotation json_serializable build_runner mocktail flutter_test
   ```

3. **Generate code:**
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the game:**
   ```bash
   flutter run
   ```

## 🎯 Game Systems

### Player System
- Experience points and leveling
- Currency management (coins and gems)
- Player statistics tracking
- Progress persistence

### Inventory System
- Item collection and storage
- Item types: weapons, armor, consumables, materials, keys
- Quantity management for stackable items
- Database persistence

### Achievement System
- Multiple achievement types (score, level, collection, time, special)
- Progress tracking with percentage completion
- Automatic unlocking when conditions are met
- Achievement notifications

### Level Management
- Progressive level unlocking
- Star rating system (0-3 stars)
- Best score tracking
- Level completion persistence

### Audio System
- Background music with seamless looping
- Sound effects for game events
- Volume controls (master, music, SFX)
- Audio caching for performance

### Settings System
- Audio preferences (music, SFX, volumes)
- Visual preferences (dark mode, language)
- Game preferences (show FPS, vibration)
- Tutorial completion tracking

## 🧪 Testing

Run tests with:

```bash
# Unit and widget tests
flutter test

# Integration tests
flutter test integration_test/
```

## 📱 Platform Support

| Platform | Status |
|----------|---------|
| Android  | ✅ Supported |
| iOS      | ✅ Supported |
| Web      | ✅ Supported |
| Windows  | ✅ Supported |
| macOS    | ✅ Supported |
| Linux    | ✅ Supported |

## 🔧 Configuration

### Environment Variables

Copy `.env` and configure:

```env
GAME_NAME={{project-name}}
GAME_VERSION=1.0.0
DEBUG_MODE=true
DATABASE_NAME={{project_name}}_game.db
```

### Database Schema

The game uses SQLite with the following main tables:
- `players` - Player information and progress
- `inventory_items` - Player inventory
- `achievements` - Achievement progress
- `levels` - Level completion status
- `game_statistics` - Gameplay statistics
- `high_scores` - Leaderboard data

## 🎨 Assets

Place your game assets in:
- `assets/images/` - Sprites, UI images, backgrounds
- `assets/audio/` - Music and sound effects
- `assets/fonts/` - Custom fonts
- `assets/data/` - Game data files (JSON, etc.)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- [Flame Engine](https://flame-engine.org/) - Flutter game engine
- [Flutter Bloc](https://bloclibrary.dev/) - State management
- [Flutter](https://flutter.dev/) - UI framework

---

Created by {{author}} using the Flutter Flame Game Template.