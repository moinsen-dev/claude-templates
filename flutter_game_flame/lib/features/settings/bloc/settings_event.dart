part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettings extends SettingsEvent {
  const LoadSettings();
}

class UpdateSoundEnabled extends SettingsEvent {
  const UpdateSoundEnabled(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}

class UpdateMusicEnabled extends SettingsEvent {
  const UpdateMusicEnabled(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}

class UpdateMasterVolume extends SettingsEvent {
  const UpdateMasterVolume(this.volume);

  final double volume;

  @override
  List<Object?> get props => [volume];
}

class UpdateMusicVolume extends SettingsEvent {
  const UpdateMusicVolume(this.volume);

  final double volume;

  @override
  List<Object?> get props => [volume];
}

class UpdateSfxVolume extends SettingsEvent {
  const UpdateSfxVolume(this.volume);

  final double volume;

  @override
  List<Object?> get props => [volume];
}

class UpdateDarkMode extends SettingsEvent {
  const UpdateDarkMode(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}

class UpdateLanguage extends SettingsEvent {
  const UpdateLanguage(this.languageCode);

  final String languageCode;

  @override
  List<Object?> get props => [languageCode];
}

class UpdateTutorialCompleted extends SettingsEvent {
  const UpdateTutorialCompleted(this.completed);

  final bool completed;

  @override
  List<Object?> get props => [completed];
}

class UpdateShowFPS extends SettingsEvent {
  const UpdateShowFPS(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}

class UpdateVibrationEnabled extends SettingsEvent {
  const UpdateVibrationEnabled(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}

class ResetSettings extends SettingsEvent {
  const ResetSettings();
}