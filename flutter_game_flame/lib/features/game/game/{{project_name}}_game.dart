import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/models/player_model.dart';
import '../../../shared/models/game_settings.dart';
import '../components/player_component.dart';
import '../components/world_component.dart';
import '../components/ui_components.dart';
import '../../player/bloc/player_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../inventory/bloc/inventory_bloc.dart';
import '../../achievements/bloc/achievements_bloc.dart';
import '../../level_management/bloc/level_bloc.dart';

/// Main game class that manages the core game loop and components
class {{ProjectName}}Game extends FlameGame 
    with HasKeyboardHandlerComponents, HasCollisionDetection, FlameBlocGame {

  // Game state
  bool _isPaused = false;
  bool _isInitialized = false;
  
  // Core components
  late WorldComponent world;
  late PlayerComponent player;
  late UiComponents ui;

  // Game settings
  GameSettings? _gameSettings;
  PlayerModel? _currentPlayer;

  @override
  Future<void> onLoad() async {
    // Initialize camera
    camera.viewfinder.visibleGameSize = size;
    
    // Create world
    world = WorldComponent();
    add(world);
    
    // Initialize UI components
    ui = UiComponents();
    add(ui);
    
    // Show initial overlays
    overlays.add('GameHUD');
    
    _isInitialized = true;
  }

  @override
  void update(double dt) {
    if (_isPaused) return;
    super.update(dt);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
  }

  // Game state management
  void pauseGame() {
    if (_isPaused) return;
    _isPaused = true;
    overlays.add('PauseMenu');
    pauseEngine();
  }

  void resumeGame() {
    if (!_isPaused) return;
    _isPaused = false;
    overlays.remove('PauseMenu');
    resumeEngine();
  }

  void togglePause() {
    if (_isPaused) {
      resumeGame();
    } else {
      pauseGame();
    }
  }

  // Player management
  void updatePlayer(PlayerModel player) {
    _currentPlayer = player;
    
    if (_isInitialized && this.player.isMounted) {
      this.player.updatePlayerData(player);
    } else if (_isInitialized) {
      _initializePlayer();
    }
  }

  void _initializePlayer() {
    if (_currentPlayer == null) return;
    
    // Remove existing player if any
    if (player.isMounted) {
      player.removeFromParent();
    }
    
    // Create new player component
    player = PlayerComponent(playerData: _currentPlayer!);
    world.add(player);
  }

  // Settings management
  void updateSettings(GameSettings settings) {
    _gameSettings = settings;
    _applySettings();
  }

  void _applySettings() {
    if (_gameSettings == null) return;
    
    // Apply audio settings through the UI components
    ui.updateAudioSettings(_gameSettings!);
    
    // Apply visual settings
    if (_gameSettings!.isDarkMode) {
      _applyDarkModeColors();
    } else {
      _applyLightModeColors();
    }
  }

  void _applyDarkModeColors() {
    // Apply dark theme colors to game components
    world.applyTheme(isDark: true);
  }

  void _applyLightModeColors() {
    // Apply light theme colors to game components  
    world.applyTheme(isDark: false);
  }

  // Game events
  void onCoinCollected(int amount) {
    if (_currentPlayer != null) {
      // Update through bloc
      read<PlayerBloc>().add(AddCoins(amount));
      
      // Trigger achievement progress
      read<AchievementsBloc>().add(
        UpdateAchievementProgress('coin_collector', amount),
      );
    }
  }

  void onLevelComplete({
    required int levelNumber,
    required int score,
    required int stars,
  }) {
    // Update level progress
    read<LevelBloc>().add(
      CompleteLevelEvent(
        levelNumber: levelNumber,
        score: score,
        stars: stars,
      ),
    );
    
    // Update achievements
    read<AchievementsBloc>().add(
      UpdateAchievementProgress('level_complete', 1),
    );
    
    // Add experience points
    final expGained = score ~/ 10; // 1 exp per 10 points
    read<PlayerBloc>().add(AddExperience(expGained));
  }

  void onItemPickup({
    required String itemId,
    required String itemType,
    int quantity = 1,
  }) {
    // Add to inventory
    read<InventoryBloc>().add(
      AddInventoryItemEvent(
        itemId: itemId,
        itemType: itemType,
        quantity: quantity,
      ),
    );
  }

  // Input handling
  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Handle pause key
    if (keysPressed.contains(LogicalKeyboardKey.escape)) {
      togglePause();
      return true;
    }
    
    // Pass to player component
    if (player.isMounted) {
      return player.onKeyEvent(event, keysPressed);
    }
    
    return false;
  }

  // Lifecycle
  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    camera.viewfinder.visibleGameSize = size;
  }

  void dispose() {
    // Clean up resources
    removeAll(children);
  }

  // Getters
  bool get isPaused => _isPaused;
  bool get isInitialized => _isInitialized;
  PlayerModel? get currentPlayer => _currentPlayer;
  GameSettings? get gameSettings => _gameSettings;
}