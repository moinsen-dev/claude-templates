import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'level_model.g.dart';

@JsonSerializable()
class LevelModel extends Equatable {
  const LevelModel({
    required this.id,
    required this.playerId,
    required this.levelNumber,
    this.isUnlocked = false,
    this.isCompleted = false,
    this.bestScore = 0,
    this.stars = 0,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String playerId;
  final int levelNumber;
  final bool isUnlocked;
  final bool isCompleted;
  final int bestScore;
  final int stars; // 0-3 stars rating
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        playerId,
        levelNumber,
        isUnlocked,
        isCompleted,
        bestScore,
        stars,
        completedAt,
        createdAt,
        updatedAt,
      ];

  LevelModel copyWith({
    String? id,
    String? playerId,
    int? levelNumber,
    bool? isUnlocked,
    bool? isCompleted,
    int? bestScore,
    int? stars,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LevelModel(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      levelNumber: levelNumber ?? this.levelNumber,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      isCompleted: isCompleted ?? this.isCompleted,
      bestScore: bestScore ?? this.bestScore,
      stars: stars ?? this.stars,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory LevelModel.fromJson(Map<String, dynamic> json) =>
      _$LevelModelFromJson(json);

  Map<String, dynamic> toJson() => _$LevelModelToJson(this);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'player_id': playerId,
      'level_number': levelNumber,
      'is_unlocked': isUnlocked ? 1 : 0,
      'is_completed': isCompleted ? 1 : 0,
      'best_score': bestScore,
      'stars': stars,
      'completed_at': completedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory LevelModel.fromMap(Map<String, dynamic> map) {
    return LevelModel(
      id: map['id'] as String,
      playerId: map['player_id'] as String,
      levelNumber: map['level_number'] as int,
      isUnlocked: (map['is_unlocked'] as int) == 1,
      isCompleted: (map['is_completed'] as int) == 1,
      bestScore: map['best_score'] as int,
      stars: map['stars'] as int,
      completedAt: map['completed_at'] != null
          ? DateTime.parse(map['completed_at'] as String)
          : null,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // Helper methods for level management
  LevelModel unlock() {
    return copyWith(
      isUnlocked: true,
      updatedAt: DateTime.now(),
    );
  }

  LevelModel complete({
    required int score,
    required int starsEarned,
  }) {
    final shouldUpdateScore = score > bestScore;
    final shouldUpdateStars = starsEarned > stars;
    
    return copyWith(
      isCompleted: true,
      bestScore: shouldUpdateScore ? score : bestScore,
      stars: shouldUpdateStars ? starsEarned : stars,
      completedAt: completedAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  LevelModel updateScore(int newScore, int newStars) {
    if (newScore <= bestScore && newStars <= stars) return this;
    
    return copyWith(
      bestScore: newScore > bestScore ? newScore : bestScore,
      stars: newStars > stars ? newStars : stars,
      updatedAt: DateTime.now(),
    );
  }

  // Star calculation helpers
  static int calculateStars(int score, int maxScore) {
    if (score <= 0 || maxScore <= 0) return 0;
    
    final percentage = score / maxScore;
    if (percentage >= 0.9) return 3;
    if (percentage >= 0.7) return 2;
    if (percentage >= 0.5) return 1;
    return 0;
  }

  bool get hasMaxStars => stars == 3;
  bool get canPlay => isUnlocked;
}