import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'player_model.g.dart';

@JsonSerializable()
class PlayerModel extends Equatable {
  const PlayerModel({
    required this.id,
    required this.name,
    this.level = 1,
    this.experience = 0,
    this.coins = 0,
    this.gems = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final int level;
  final int experience;
  final int coins;
  final int gems;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        name,
        level,
        experience,
        coins,
        gems,
        createdAt,
        updatedAt,
      ];

  PlayerModel copyWith({
    String? id,
    String? name,
    int? level,
    int? experience,
    int? coins,
    int? gems,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PlayerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      coins: coins ?? this.coins,
      gems: gems ?? this.gems,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory PlayerModel.fromJson(Map<String, dynamic> json) =>
      _$PlayerModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerModelToJson(this);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'level': level,
      'experience': experience,
      'coins': coins,
      'gems': gems,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory PlayerModel.fromMap(Map<String, dynamic> map) {
    return PlayerModel(
      id: map['id'] as String,
      name: map['name'] as String,
      level: map['level'] as int,
      experience: map['experience'] as int,
      coins: map['coins'] as int,
      gems: map['gems'] as int,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // Helper methods for game logic
  int get experienceToNextLevel => level * 100;
  
  bool get canLevelUp => experience >= experienceToNextLevel;
  
  double get experienceProgress => experience / experienceToNextLevel;
  
  PlayerModel levelUp() {
    if (!canLevelUp) return this;
    
    return copyWith(
      level: level + 1,
      experience: experience - experienceToNextLevel,
      updatedAt: DateTime.now(),
    );
  }
  
  PlayerModel addExperience(int exp) {
    return copyWith(
      experience: experience + exp,
      updatedAt: DateTime.now(),
    );
  }
  
  PlayerModel addCoins(int amount) {
    return copyWith(
      coins: coins + amount,
      updatedAt: DateTime.now(),
    );
  }
  
  PlayerModel spendCoins(int amount) {
    if (coins < amount) throw Exception('Insufficient coins');
    
    return copyWith(
      coins: coins - amount,
      updatedAt: DateTime.now(),
    );
  }
  
  PlayerModel addGems(int amount) {
    return copyWith(
      gems: gems + amount,
      updatedAt: DateTime.now(),
    );
  }
  
  PlayerModel spendGems(int amount) {
    if (gems < amount) throw Exception('Insufficient gems');
    
    return copyWith(
      gems: gems - amount,
      updatedAt: DateTime.now(),
    );
  }
}