import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../game/{{project_name}}_game.dart';
import '../widgets/game_ui_overlay.dart';
import '../widgets/pause_menu_overlay.dart';
import '../widgets/game_hud_overlay.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../player/bloc/player_bloc.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late {{ProjectName}}Game gameInstance;

  @override
  void initState() {
    super.initState();
    gameInstance = {{ProjectName}}Game();
  }

  @override
  void dispose() {
    gameInstance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<SettingsBloc, SettingsState>(
            listener: (context, state) {
              if (state is SettingsLoaded) {
                gameInstance.updateSettings(state.settings);
              }
            },
          ),
          BlocListener<PlayerBloc, PlayerState>(
            listener: (context, state) {
              if (state is PlayerLoaded) {
                gameInstance.updatePlayer(state.player);
              }
            },
          ),
        ],
        child: GameWidget<{{ProjectName}}Game>.controlled(
          gameFactory: () => gameInstance,
          overlayBuilderMap: {
            'GameHUD': (context, game) => GameHudOverlay(game: game),
            'GameUI': (context, game) => GameUiOverlay(game: game),
            'PauseMenu': (context, game) => PauseMenuOverlay(game: game),
          },
        ),
      ),
    );
  }
}