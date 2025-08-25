part of 'player_bloc.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object?> get props => [];
}

class LoadPlayer extends PlayerEvent {
  const LoadPlayer({this.playerId});

  final String? playerId;

  @override
  List<Object?> get props => [playerId];
}

class CreatePlayer extends PlayerEvent {
  const CreatePlayer({required this.name});

  final String name;

  @override
  List<Object?> get props => [name];
}

class UpdatePlayerName extends PlayerEvent {
  const UpdatePlayerName({required this.name});

  final String name;

  @override
  List<Object?> get props => [name];
}

class AddExperience extends PlayerEvent {
  const AddExperience(this.amount);

  final int amount;

  @override
  List<Object?> get props => [amount];
}

class AddCoins extends PlayerEvent {
  const AddCoins(this.amount);

  final int amount;

  @override
  List<Object?> get props => [amount];
}

class SpendCoins extends PlayerEvent {
  const SpendCoins(this.amount);

  final int amount;

  @override
  List<Object?> get props => [amount];
}

class AddGems extends PlayerEvent {
  const AddGems(this.amount);

  final int amount;

  @override
  List<Object?> get props => [amount];
}

class SpendGems extends PlayerEvent {
  const SpendGems(this.amount);

  final int amount;

  @override
  List<Object?> get props => [amount];
}

class LevelUpPlayer extends PlayerEvent {
  const LevelUpPlayer();
}