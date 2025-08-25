import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'achievement_model.g.dart';

enum AchievementType {
  score,
  level,
  collection,
  time,
  special,
}

@JsonSerializable()
class AchievementModel extends Equatable {
  const AchievementModel({
    required this.id,
    required this.playerId,
    required this.achievementType,
    required this.title,
    required this.description,
    this.isUnlocked = false,
    this.progress = 0,
    this.maxProgress = 100,
    this.unlockedAt,
    required this.createdAt,
  });

  final String id;
  final String playerId;
  final AchievementType achievementType;
  final String title;
  final String description;
  final bool isUnlocked;
  final int progress;
  final int maxProgress;
  final DateTime? unlockedAt;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        playerId,
        achievementType,
        title,
        description,
        isUnlocked,
        progress,
        maxProgress,
        unlockedAt,
        createdAt,
      ];

  AchievementModel copyWith({
    String? id,
    String? playerId,
    AchievementType? achievementType,
    String? title,
    String? description,
    bool? isUnlocked,
    int? progress,
    int? maxProgress,
    DateTime? unlockedAt,
    DateTime? createdAt,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      achievementType: achievementType ?? this.achievementType,
      title: title ?? this.title,
      description: description ?? this.description,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      progress: progress ?? this.progress,
      maxProgress: maxProgress ?? this.maxProgress,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);

  Map<String, dynamic> toJson() => _$AchievementModelToJson(this);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'player_id': playerId,
      'achievement_type': achievementType.name,
      'title': title,
      'description': description,
      'is_unlocked': isUnlocked ? 1 : 0,
      'progress': progress,
      'max_progress': maxProgress,
      'unlocked_at': unlockedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory AchievementModel.fromMap(Map<String, dynamic> map) {
    return AchievementModel(
      id: map['id'] as String,
      playerId: map['player_id'] as String,
      achievementType: AchievementType.values.byName(map['achievement_type'] as String),
      title: map['title'] as String,
      description: map['description'] as String,
      isUnlocked: (map['is_unlocked'] as int) == 1,
      progress: map['progress'] as int,
      maxProgress: map['max_progress'] as int,
      unlockedAt: map['unlocked_at'] != null 
          ? DateTime.parse(map['unlocked_at'] as String)
          : null,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  // Helper methods for achievement logic
  double get progressPercentage => maxProgress > 0 ? progress / maxProgress : 0.0;
  
  bool get isCompleted => progress >= maxProgress && !isUnlocked;
  
  AchievementModel updateProgress(int newProgress) {
    final updatedProgress = newProgress.clamp(0, maxProgress);
    final shouldUnlock = updatedProgress >= maxProgress && !isUnlocked;
    
    return copyWith(
      progress: updatedProgress,
      isUnlocked: shouldUnlock ? true : isUnlocked,
      unlockedAt: shouldUnlock ? DateTime.now() : unlockedAt,
    );
  }
  
  AchievementModel addProgress(int progressToAdd) {
    return updateProgress(progress + progressToAdd);
  }
  
  AchievementModel unlock() {
    return copyWith(
      isUnlocked: true,
      progress: maxProgress,
      unlockedAt: DateTime.now(),
    );
  }
}