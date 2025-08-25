import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'game_statistics_model.g.dart';

@JsonSerializable()
class GameStatisticsModel extends Equatable {
  const GameStatisticsModel({
    required this.id,
    required this.playerId,
    this.totalPlayTime = 0,
    this.gamesPlayed = 0,
    this.gamesWon = 0,
    this.totalScore = 0,
    this.highestLevel = 1,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String playerId;
  final int totalPlayTime; // in seconds
  final int gamesPlayed;
  final int gamesWon;
  final int totalScore;
  final int highestLevel;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        playerId,
        totalPlayTime,
        gamesPlayed,
        gamesWon,
        totalScore,
        highestLevel,
        createdAt,
        updatedAt,
      ];

  GameStatisticsModel copyWith({
    String? id,
    String? playerId,
    int? totalPlayTime,
    int? gamesPlayed,
    int? gamesWon,
    int? totalScore,
    int? highestLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameStatisticsModel(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      totalPlayTime: totalPlayTime ?? this.totalPlayTime,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      gamesWon: gamesWon ?? this.gamesWon,
      totalScore: totalScore ?? this.totalScore,
      highestLevel: highestLevel ?? this.highestLevel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory GameStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$GameStatisticsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GameStatisticsModelToJson(this);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'player_id': playerId,
      'total_play_time': totalPlayTime,
      'games_played': gamesPlayed,
      'games_won': gamesWon,
      'total_score': totalScore,
      'highest_level': highestLevel,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory GameStatisticsModel.fromMap(Map<String, dynamic> map) {
    return GameStatisticsModel(
      id: map['id'] as String,
      playerId: map['player_id'] as String,
      totalPlayTime: map['total_play_time'] as int,
      gamesPlayed: map['games_played'] as int,
      gamesWon: map['games_won'] as int,
      totalScore: map['total_score'] as int,
      highestLevel: map['highest_level'] as int,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // Helper methods for statistics
  double get winRate => gamesPlayed > 0 ? gamesWon / gamesPlayed : 0.0;
  
  double get averageScore => gamesPlayed > 0 ? totalScore / gamesPlayed : 0.0;
  
  Duration get totalPlayDuration => Duration(seconds: totalPlayTime);
  
  String get formattedPlayTime {
    final duration = totalPlayDuration;
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  GameStatisticsModel incrementPlayTime(int seconds) {
    return copyWith(
      totalPlayTime: totalPlayTime + seconds,
      updatedAt: DateTime.now(),
    );
  }

  GameStatisticsModel recordGamePlayed({
    required bool won,
    required int score,
    int? level,
  }) {
    return copyWith(
      gamesPlayed: gamesPlayed + 1,
      gamesWon: won ? gamesWon + 1 : gamesWon,
      totalScore: totalScore + score,
      highestLevel: level != null && level > highestLevel ? level : highestLevel,
      updatedAt: DateTime.now(),
    );
  }

  GameStatisticsModel updateHighestLevel(int level) {
    if (level <= highestLevel) return this;
    
    return copyWith(
      highestLevel: level,
      updatedAt: DateTime.now(),
    );
  }
}