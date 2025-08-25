import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/database/database_service.dart';
import 'core/services/audio_service.dart';
import 'core/services/storage_service.dart';
import 'features/game/presentation/game_page.dart';
import 'features/settings/bloc/settings_bloc.dart';
import 'features/player/bloc/player_bloc.dart';
import 'features/inventory/bloc/inventory_bloc.dart';
import 'features/achievements/bloc/achievements_bloc.dart';
import 'features/level_management/bloc/level_bloc.dart';
import 'shared/themes/game_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  await dotenv.load();
  
  // Initialize services
  final sharedPreferences = await SharedPreferences.getInstance();
  final databaseService = DatabaseService();
  await databaseService.initialize();
  
  final storageService = StorageService(sharedPreferences);
  final audioService = AudioService();
  
  // Set preferred orientations for mobile
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  runApp({{ProjectName}}App(
    storageService: storageService,
    databaseService: databaseService,
    audioService: audioService,
  ));
}

class {{ProjectName}}App extends StatelessWidget {
  const {{ProjectName}}App({
    super.key,
    required this.storageService,
    required this.databaseService,
    required this.audioService,
  });

  final StorageService storageService;
  final DatabaseService databaseService;
  final AudioService audioService;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SettingsBloc(
            storageService: storageService,
            audioService: audioService,
          )..add(const LoadSettings()),
        ),
        BlocProvider(
          create: (context) => PlayerBloc(
            databaseService: databaseService,
          )..add(const LoadPlayer()),
        ),
        BlocProvider(
          create: (context) => InventoryBloc(
            databaseService: databaseService,
          )..add(const LoadInventory()),
        ),
        BlocProvider(
          create: (context) => AchievementsBloc(
            databaseService: databaseService,
          )..add(const LoadAchievements()),
        ),
        BlocProvider(
          create: (context) => LevelBloc(
            databaseService: databaseService,
          )..add(const LoadLevels()),
        ),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp(
            title: '{{project-name}}',
            theme: GameTheme.lightTheme,
            darkTheme: GameTheme.darkTheme,
            themeMode: settingsState is SettingsLoaded
                ? settingsState.settings.isDarkMode
                    ? ThemeMode.dark
                    : ThemeMode.light
                : ThemeMode.system,
            home: const GamePage(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}