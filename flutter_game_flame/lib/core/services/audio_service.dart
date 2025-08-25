import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  static const String _musicPrefix = 'music/';
  static const String _sfxPrefix = 'sounds/';

  // Background music management
  final Map<String, String> _musicCache = {};
  String? _currentMusic;
  bool _isMusicEnabled = true;
  bool _isSfxEnabled = true;
  double _masterVolume = 1.0;
  double _musicVolume = 0.8;
  double _sfxVolume = 1.0;

  // Initialize the audio service
  Future<void> initialize() async {
    try {
      // Preload commonly used audio files
      await _preloadAudioFiles();
    } catch (e) {
      if (kDebugMode) {
        print('Audio service initialization failed: $e');
      }
    }
  }

  Future<void> _preloadAudioFiles() async {
    // Preload common sound effects
    final commonSfx = [
      'button_click.wav',
      'success.wav',
      'error.wav',
      'coin_pickup.wav',
      'level_complete.wav',
    ];

    for (final sfx in commonSfx) {
      try {
        await FlameAudio.audioCache.load('$_sfxPrefix$sfx');
      } catch (e) {
        if (kDebugMode) {
          print('Failed to preload SFX: $sfx - $e');
        }
      }
    }

    // Preload background music
    final commonMusic = [
      'menu_theme.mp3',
      'gameplay_theme.mp3',
    ];

    for (final music in commonMusic) {
      try {
        await FlameAudio.audioCache.load('$_musicPrefix$music');
      } catch (e) {
        if (kDebugMode) {
          print('Failed to preload music: $music - $e');
        }
      }
    }
  }

  // Volume control
  void setMasterVolume(double volume) {
    _masterVolume = volume.clamp(0.0, 1.0);
  }

  void setMusicVolume(double volume) {
    _musicVolume = volume.clamp(0.0, 1.0);
  }

  void setSfxVolume(double volume) {
    _sfxVolume = volume.clamp(0.0, 1.0);
  }

  double get masterVolume => _masterVolume;
  double get musicVolume => _musicVolume;
  double get sfxVolume => _sfxVolume;
  double get effectiveMusicVolume => _masterVolume * _musicVolume;
  double get effectiveSfxVolume => _masterVolume * _sfxVolume;

  // Enable/disable audio
  void setMusicEnabled(bool enabled) {
    _isMusicEnabled = enabled;
    if (!enabled) {
      stopMusic();
    }
  }

  void setSfxEnabled(bool enabled) {
    _isSfxEnabled = enabled;
  }

  bool get isMusicEnabled => _isMusicEnabled;
  bool get isSfxEnabled => _isSfxEnabled;

  // Background music methods
  Future<void> playMusic(String filename, {bool loop = true}) async {
    if (!_isMusicEnabled || effectiveMusicVolume == 0) return;

    try {
      final fullPath = '$_musicPrefix$filename';
      
      // Stop current music if different
      if (_currentMusic != fullPath) {
        await stopMusic();
      }

      _currentMusic = fullPath;
      _musicCache[filename] = fullPath;

      await FlameAudio.bgm.play(fullPath, volume: effectiveMusicVolume);
    } catch (e) {
      if (kDebugMode) {
        print('Failed to play music: $filename - $e');
      }
    }
  }

  Future<void> stopMusic() async {
    try {
      await FlameAudio.bgm.stop();
      _currentMusic = null;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to stop music: $e');
      }
    }
  }

  Future<void> pauseMusic() async {
    try {
      await FlameAudio.bgm.pause();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to pause music: $e');
      }
    }
  }

  Future<void> resumeMusic() async {
    try {
      await FlameAudio.bgm.resume();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to resume music: $e');
      }
    }
  }

  // Sound effects methods
  Future<void> playSfx(String filename, {double? volume}) async {
    if (!_isSfxEnabled || effectiveSfxVolume == 0) return;

    try {
      final fullPath = '$_sfxPrefix$filename';
      final effectiveVolume = (volume ?? 1.0) * effectiveSfxVolume;
      
      await FlameAudio.play(fullPath, volume: effectiveVolume);
    } catch (e) {
      if (kDebugMode) {
        print('Failed to play SFX: $filename - $e');
      }
    }
  }

  // Convenience methods for common sounds
  Future<void> playButtonClick() => playSfx('button_click.wav');
  
  Future<void> playSuccess() => playSfx('success.wav');
  
  Future<void> playError() => playSfx('error.wav');
  
  Future<void> playCoinPickup() => playSfx('coin_pickup.wav');
  
  Future<void> playLevelComplete() => playSfx('level_complete.wav');

  // Menu music
  Future<void> playMenuMusic() => playMusic('menu_theme.mp3');
  
  // Gameplay music
  Future<void> playGameplayMusic() => playMusic('gameplay_theme.mp3');

  // Audio management
  Future<void> stopAllSounds() async {
    await stopMusic();
    await FlameAudio.audioCache.clearAll();
  }

  void updateSettings({
    bool? musicEnabled,
    bool? sfxEnabled,
    double? masterVolume,
    double? musicVolume,
    double? sfxVolume,
  }) {
    if (musicEnabled != null) setMusicEnabled(musicEnabled);
    if (sfxEnabled != null) setSfxEnabled(sfxEnabled);
    if (masterVolume != null) setMasterVolume(masterVolume);
    if (musicVolume != null) setMusicVolume(musicVolume);
    if (sfxVolume != null) setSfxVolume(sfxVolume);

    // Update current music volume if playing
    if (_currentMusic != null && _isMusicEnabled) {
      FlameAudio.bgm.audioPlayer.setVolume(effectiveMusicVolume);
    }
  }

  // Cleanup
  void dispose() {
    stopAllSounds();
    _musicCache.clear();
  }
}