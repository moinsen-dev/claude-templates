import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  StorageService(this._preferences);
  
  final SharedPreferences _preferences;

  // Keys for different types of data
  static const String _currentPlayerIdKey = 'current_player_id';
  static const String _gameSettingsKey = 'game_settings';
  static const String _soundEnabledKey = 'sound_enabled';
  static const String _musicEnabledKey = 'music_enabled';
  static const String _masterVolumeKey = 'master_volume';
  static const String _musicVolumeKey = 'music_volume';
  static const String _sfxVolumeKey = 'sfx_volume';
  static const String _isDarkModeKey = 'is_dark_mode';
  static const String _languageCodeKey = 'language_code';
  static const String _tutorialCompletedKey = 'tutorial_completed';
  static const String _firstLaunchKey = 'first_launch';

  // Player management
  Future<void> setCurrentPlayerId(String playerId) async {
    await _preferences.setString(_currentPlayerIdKey, playerId);
  }

  String? getCurrentPlayerId() {
    return _preferences.getString(_currentPlayerIdKey);
  }

  Future<void> removeCurrentPlayerId() async {
    await _preferences.remove(_currentPlayerIdKey);
  }

  // Audio settings
  Future<void> setSoundEnabled(bool enabled) async {
    await _preferences.setBool(_soundEnabledKey, enabled);
  }

  bool isSoundEnabled() {
    return _preferences.getBool(_soundEnabledKey) ?? true;
  }

  Future<void> setMusicEnabled(bool enabled) async {
    await _preferences.setBool(_musicEnabledKey, enabled);
  }

  bool isMusicEnabled() {
    return _preferences.getBool(_musicEnabledKey) ?? true;
  }

  Future<void> setMasterVolume(double volume) async {
    await _preferences.setDouble(_masterVolumeKey, volume.clamp(0.0, 1.0));
  }

  double getMasterVolume() {
    return _preferences.getDouble(_masterVolumeKey) ?? 1.0;
  }

  Future<void> setMusicVolume(double volume) async {
    await _preferences.setDouble(_musicVolumeKey, volume.clamp(0.0, 1.0));
  }

  double getMusicVolume() {
    return _preferences.getDouble(_musicVolumeKey) ?? 0.8;
  }

  Future<void> setSfxVolume(double volume) async {
    await _preferences.setDouble(_sfxVolumeKey, volume.clamp(0.0, 1.0));
  }

  double getSfxVolume() {
    return _preferences.getDouble(_sfxVolumeKey) ?? 1.0;
  }

  // Theme settings
  Future<void> setDarkMode(bool isDarkMode) async {
    await _preferences.setBool(_isDarkModeKey, isDarkMode);
  }

  bool isDarkMode() {
    return _preferences.getBool(_isDarkModeKey) ?? false;
  }

  // Language settings
  Future<void> setLanguageCode(String languageCode) async {
    await _preferences.setString(_languageCodeKey, languageCode);
  }

  String getLanguageCode() {
    return _preferences.getString(_languageCodeKey) ?? 'en';
  }

  // Game progress
  Future<void> setTutorialCompleted(bool completed) async {
    await _preferences.setBool(_tutorialCompletedKey, completed);
  }

  bool isTutorialCompleted() {
    return _preferences.getBool(_tutorialCompletedKey) ?? false;
  }

  Future<void> setFirstLaunch(bool isFirstLaunch) async {
    await _preferences.setBool(_firstLaunchKey, isFirstLaunch);
  }

  bool isFirstLaunch() {
    return _preferences.getBool(_firstLaunchKey) ?? true;
  }

  // Generic methods for custom data
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  String? getString(String key) {
    return _preferences.getString(key);
  }

  Future<void> setInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  int? getInt(String key) {
    return _preferences.getInt(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  Future<void> setDouble(String key, double value) async {
    await _preferences.setDouble(key, value);
  }

  double? getDouble(String key) {
    return _preferences.getDouble(key);
  }

  // Complex data storage (JSON)
  Future<void> setMap(String key, Map<String, dynamic> value) async {
    final jsonString = json.encode(value);
    await _preferences.setString(key, jsonString);
  }

  Map<String, dynamic>? getMap(String key) {
    final jsonString = _preferences.getString(key);
    if (jsonString == null) return null;
    
    try {
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  Future<void> setList(String key, List<dynamic> value) async {
    final jsonString = json.encode(value);
    await _preferences.setString(key, jsonString);
  }

  List<dynamic>? getList(String key) {
    final jsonString = _preferences.getString(key);
    if (jsonString == null) return null;
    
    try {
      return json.decode(jsonString) as List<dynamic>;
    } catch (e) {
      return null;
    }
  }

  // Utility methods
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  Future<void> clear() async {
    await _preferences.clear();
  }

  bool containsKey(String key) {
    return _preferences.containsKey(key);
  }

  Set<String> getKeys() {
    return _preferences.getKeys();
  }

  // Game settings as a complete object
  Future<void> setGameSettings(Map<String, dynamic> settings) async {
    await setMap(_gameSettingsKey, settings);
  }

  Map<String, dynamic> getGameSettings() {
    return getMap(_gameSettingsKey) ?? <String, dynamic>{};
  }

  // Reset all settings to default
  Future<void> resetToDefaults() async {
    await setSoundEnabled(true);
    await setMusicEnabled(true);
    await setMasterVolume(1.0);
    await setMusicVolume(0.8);
    await setSfxVolume(1.0);
    await setDarkMode(false);
    await setLanguageCode('en');
    await setTutorialCompleted(false);
    await setFirstLaunch(true);
  }
}