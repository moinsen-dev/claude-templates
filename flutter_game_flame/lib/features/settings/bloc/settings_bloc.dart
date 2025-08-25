import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/services/audio_service.dart';
import '../../../shared/models/game_settings.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required this.storageService,
    required this.audioService,
  }) : super(const SettingsInitial()) {
    on<LoadSettings>(_onLoadSettings);
    on<UpdateSoundEnabled>(_onUpdateSoundEnabled);
    on<UpdateMusicEnabled>(_onUpdateMusicEnabled);
    on<UpdateMasterVolume>(_onUpdateMasterVolume);
    on<UpdateMusicVolume>(_onUpdateMusicVolume);
    on<UpdateSfxVolume>(_onUpdateSfxVolume);
    on<UpdateDarkMode>(_onUpdateDarkMode);
    on<UpdateLanguage>(_onUpdateLanguage);
    on<UpdateTutorialCompleted>(_onUpdateTutorialCompleted);
    on<UpdateShowFPS>(_onUpdateShowFPS);
    on<UpdateVibrationEnabled>(_onUpdateVibrationEnabled);
    on<ResetSettings>(_onResetSettings);
  }

  final StorageService storageService;
  final AudioService audioService;

  Future<void> _onLoadSettings(
    LoadSettings event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      emit(const SettingsLoading());

      final settings = GameSettings(
        isSoundEnabled: storageService.isSoundEnabled(),
        isMusicEnabled: storageService.isMusicEnabled(),
        masterVolume: storageService.getMasterVolume(),
        musicVolume: storageService.getMusicVolume(),
        sfxVolume: storageService.getSfxVolume(),
        isDarkMode: storageService.isDarkMode(),
        languageCode: storageService.getLanguageCode(),
        isTutorialCompleted: storageService.isTutorialCompleted(),
        showFPS: storageService.getBool('show_fps') ?? false,
        enableVibration: storageService.getBool('enable_vibration') ?? true,
      );

      // Apply settings to audio service
      audioService.updateSettings(
        musicEnabled: settings.isMusicEnabled,
        sfxEnabled: settings.isSoundEnabled,
        masterVolume: settings.masterVolume,
        musicVolume: settings.musicVolume,
        sfxVolume: settings.sfxVolume,
      );

      emit(SettingsLoaded(settings: settings));
    } catch (error) {
      emit(SettingsError(message: 'Failed to load settings: $error'));
    }
  }

  Future<void> _onUpdateSoundEnabled(
    UpdateSoundEnabled event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        isSoundEnabled: event.enabled,
      );

      await storageService.setSoundEnabled(event.enabled);
      audioService.setSfxEnabled(event.enabled);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateMusicEnabled(
    UpdateMusicEnabled event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        isMusicEnabled: event.enabled,
      );

      await storageService.setMusicEnabled(event.enabled);
      audioService.setMusicEnabled(event.enabled);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateMasterVolume(
    UpdateMasterVolume event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        masterVolume: event.volume,
      );

      await storageService.setMasterVolume(event.volume);
      audioService.setMasterVolume(event.volume);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateMusicVolume(
    UpdateMusicVolume event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        musicVolume: event.volume,
      );

      await storageService.setMusicVolume(event.volume);
      audioService.setMusicVolume(event.volume);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateSfxVolume(
    UpdateSfxVolume event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        sfxVolume: event.volume,
      );

      await storageService.setSfxVolume(event.volume);
      audioService.setSfxVolume(event.volume);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateDarkMode(
    UpdateDarkMode event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        isDarkMode: event.enabled,
      );

      await storageService.setDarkMode(event.enabled);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateLanguage(
    UpdateLanguage event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        languageCode: event.languageCode,
      );

      await storageService.setLanguageCode(event.languageCode);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateTutorialCompleted(
    UpdateTutorialCompleted event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        isTutorialCompleted: event.completed,
      );

      await storageService.setTutorialCompleted(event.completed);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateShowFPS(
    UpdateShowFPS event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        showFPS: event.enabled,
      );

      await storageService.setBool('show_fps', event.enabled);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onUpdateVibrationEnabled(
    UpdateVibrationEnabled event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      final updatedSettings = currentState.settings.copyWith(
        enableVibration: event.enabled,
      );

      await storageService.setBool('enable_vibration', event.enabled);

      emit(SettingsLoaded(settings: updatedSettings));
    }
  }

  Future<void> _onResetSettings(
    ResetSettings event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      emit(const SettingsLoading());

      await storageService.resetToDefaults();
      
      const defaultSettings = GameSettings();
      
      // Apply default settings to audio service
      audioService.updateSettings(
        musicEnabled: defaultSettings.isMusicEnabled,
        sfxEnabled: defaultSettings.isSoundEnabled,
        masterVolume: defaultSettings.masterVolume,
        musicVolume: defaultSettings.musicVolume,
        sfxVolume: defaultSettings.sfxVolume,
      );

      emit(const SettingsLoaded(settings: GameSettings()));
    } catch (error) {
      emit(SettingsError(message: 'Failed to reset settings: $error'));
    }
  }
}