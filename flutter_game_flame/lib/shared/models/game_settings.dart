import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'game_settings.g.dart';

@JsonSerializable()
class GameSettings extends Equatable {
  const GameSettings({
    this.isSoundEnabled = true,
    this.isMusicEnabled = true,
    this.masterVolume = 1.0,
    this.musicVolume = 0.8,
    this.sfxVolume = 1.0,
    this.isDarkMode = false,
    this.languageCode = 'en',
    this.isTutorialCompleted = false,
    this.showFPS = false,
    this.enableVibration = true,
  });

  final bool isSoundEnabled;
  final bool isMusicEnabled;
  final double masterVolume;
  final double musicVolume;
  final double sfxVolume;
  final bool isDarkMode;
  final String languageCode;
  final bool isTutorialCompleted;
  final bool showFPS;
  final bool enableVibration;

  @override
  List<Object?> get props => [
        isSoundEnabled,
        isMusicEnabled,
        masterVolume,
        musicVolume,
        sfxVolume,
        isDarkMode,
        languageCode,
        isTutorialCompleted,
        showFPS,
        enableVibration,
      ];

  GameSettings copyWith({
    bool? isSoundEnabled,
    bool? isMusicEnabled,
    double? masterVolume,
    double? musicVolume,
    double? sfxVolume,
    bool? isDarkMode,
    String? languageCode,
    bool? isTutorialCompleted,
    bool? showFPS,
    bool? enableVibration,
  }) {
    return GameSettings(
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
      isMusicEnabled: isMusicEnabled ?? this.isMusicEnabled,
      masterVolume: masterVolume ?? this.masterVolume,
      musicVolume: musicVolume ?? this.musicVolume,
      sfxVolume: sfxVolume ?? this.sfxVolume,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      languageCode: languageCode ?? this.languageCode,
      isTutorialCompleted: isTutorialCompleted ?? this.isTutorialCompleted,
      showFPS: showFPS ?? this.showFPS,
      enableVibration: enableVibration ?? this.enableVibration,
    );
  }

  factory GameSettings.fromJson(Map<String, dynamic> json) =>
      _$GameSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$GameSettingsToJson(this);

  // Helper methods
  double get effectiveMusicVolume => isMusicEnabled ? masterVolume * musicVolume : 0.0;
  double get effectiveSfxVolume => isSoundEnabled ? masterVolume * sfxVolume : 0.0;

  static GameSettings get defaultSettings => const GameSettings();
}