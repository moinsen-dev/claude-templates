import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/database_service.dart';
import '../../../core/models/player_model.dart';

part 'player_event.dart';
part 'player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  PlayerBloc({required this.databaseService}) : super(const PlayerInitial()) {
    on<LoadPlayer>(_onLoadPlayer);
    on<CreatePlayer>(_onCreatePlayer);
    on<UpdatePlayerName>(_onUpdatePlayerName);
    on<AddExperience>(_onAddExperience);
    on<AddCoins>(_onAddCoins);
    on<SpendCoins>(_onSpendCoins);
    on<AddGems>(_onAddGems);
    on<SpendGems>(_onSpendGems);
    on<LevelUpPlayer>(_onLevelUpPlayer);
  }

  final DatabaseService databaseService;
  final _uuid = const Uuid();

  Future<void> _onLoadPlayer(
    LoadPlayer event,
    Emitter<PlayerState> emit,
  ) async {
    try {
      emit(const PlayerLoading());

      PlayerModel? player;
      
      if (event.playerId != null) {
        player = await databaseService.getPlayer(event.playerId!);
      }
      
      if (player == null) {
        // Create default player if none exists
        player = PlayerModel(
          id: _uuid.v4(),
          name: 'Player',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        await databaseService.createPlayer(player);
      }

      emit(PlayerLoaded(player: player));
    } catch (error) {
      emit(PlayerError(message: 'Failed to load player: $error'));
    }
  }

  Future<void> _onCreatePlayer(
    CreatePlayer event,
    Emitter<PlayerState> emit,
  ) async {
    try {
      emit(const PlayerLoading());

      final player = PlayerModel(
        id: _uuid.v4(),
        name: event.name,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await databaseService.createPlayer(player);

      emit(PlayerLoaded(player: player));
    } catch (error) {
      emit(PlayerError(message: 'Failed to create player: $error'));
    }
  }

  Future<void> _onUpdatePlayerName(
    UpdatePlayerName event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        final updatedPlayer = currentState.player.copyWith(
          name: event.name,
          updatedAt: DateTime.now(),
        );

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to update player name: $error'));
      }
    }
  }

  Future<void> _onAddExperience(
    AddExperience event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        var updatedPlayer = currentState.player.addExperience(event.amount);

        // Check for level up
        while (updatedPlayer.canLevelUp) {
          updatedPlayer = updatedPlayer.levelUp();
        }

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to add experience: $error'));
      }
    }
  }

  Future<void> _onAddCoins(
    AddCoins event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        final updatedPlayer = currentState.player.addCoins(event.amount);

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to add coins: $error'));
      }
    }
  }

  Future<void> _onSpendCoins(
    SpendCoins event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        
        if (currentState.player.coins < event.amount) {
          emit(const PlayerError(message: 'Insufficient coins'));
          return;
        }

        final updatedPlayer = currentState.player.spendCoins(event.amount);

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to spend coins: $error'));
      }
    }
  }

  Future<void> _onAddGems(
    AddGems event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        final updatedPlayer = currentState.player.addGems(event.amount);

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to add gems: $error'));
      }
    }
  }

  Future<void> _onSpendGems(
    SpendGems event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        
        if (currentState.player.gems < event.amount) {
          emit(const PlayerError(message: 'Insufficient gems'));
          return;
        }

        final updatedPlayer = currentState.player.spendGems(event.amount);

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to spend gems: $error'));
      }
    }
  }

  Future<void> _onLevelUpPlayer(
    LevelUpPlayer event,
    Emitter<PlayerState> emit,
  ) async {
    if (state is PlayerLoaded) {
      try {
        final currentState = state as PlayerLoaded;
        
        if (!currentState.player.canLevelUp) {
          emit(const PlayerError(message: 'Cannot level up yet'));
          return;
        }

        final updatedPlayer = currentState.player.levelUp();

        await databaseService.updatePlayer(updatedPlayer);

        emit(PlayerLoaded(player: updatedPlayer));
      } catch (error) {
        emit(PlayerError(message: 'Failed to level up: $error'));
      }
    }
  }
}