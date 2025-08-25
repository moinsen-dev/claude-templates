import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/player_model.dart';
import '../models/inventory_model.dart';
import '../models/achievement_model.dart';
import '../models/level_model.dart';
import '../models/game_statistics_model.dart';

class DatabaseService {
  static Database? _database;
  
  String get _databaseName => dotenv.env['DATABASE_NAME'] ?? '{{project_name}}_game.db';
  int get _databaseVersion => int.parse(dotenv.env['DATABASE_VERSION'] ?? '1');

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _databaseName);
    
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _createTables,
      onUpgrade: _upgradeTables,
    );
  }

  Future<void> initialize() async {
    await database;
  }

  Future<void> _createTables(Database db, int version) async {
    // Player table
    await db.execute('''
      CREATE TABLE players (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        level INTEGER NOT NULL DEFAULT 1,
        experience INTEGER NOT NULL DEFAULT 0,
        coins INTEGER NOT NULL DEFAULT 0,
        gems INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Inventory table
    await db.execute('''
      CREATE TABLE inventory_items (
        id TEXT PRIMARY KEY,
        player_id TEXT NOT NULL,
        item_type TEXT NOT NULL,
        item_id TEXT NOT NULL,
        quantity INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (player_id) REFERENCES players (id)
      )
    ''');

    // Achievements table
    await db.execute('''
      CREATE TABLE achievements (
        id TEXT PRIMARY KEY,
        player_id TEXT NOT NULL,
        achievement_type TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        is_unlocked INTEGER NOT NULL DEFAULT 0,
        progress INTEGER NOT NULL DEFAULT 0,
        max_progress INTEGER NOT NULL DEFAULT 100,
        unlocked_at TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (player_id) REFERENCES players (id)
      )
    ''');

    // Levels table
    await db.execute('''
      CREATE TABLE levels (
        id TEXT PRIMARY KEY,
        player_id TEXT NOT NULL,
        level_number INTEGER NOT NULL,
        is_unlocked INTEGER NOT NULL DEFAULT 0,
        is_completed INTEGER NOT NULL DEFAULT 0,
        best_score INTEGER NOT NULL DEFAULT 0,
        stars INTEGER NOT NULL DEFAULT 0,
        completed_at TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (player_id) REFERENCES players (id)
      )
    ''');

    // Game statistics table
    await db.execute('''
      CREATE TABLE game_statistics (
        id TEXT PRIMARY KEY,
        player_id TEXT NOT NULL,
        total_play_time INTEGER NOT NULL DEFAULT 0,
        games_played INTEGER NOT NULL DEFAULT 0,
        games_won INTEGER NOT NULL DEFAULT 0,
        total_score INTEGER NOT NULL DEFAULT 0,
        highest_level INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (player_id) REFERENCES players (id)
      )
    ''');

    // High scores table
    await db.execute('''
      CREATE TABLE high_scores (
        id TEXT PRIMARY KEY,
        player_id TEXT NOT NULL,
        score INTEGER NOT NULL,
        level_id TEXT,
        achieved_at TEXT NOT NULL,
        FOREIGN KEY (player_id) REFERENCES players (id)
      )
    ''');
  }

  Future<void> _upgradeTables(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    // Example:
    // if (oldVersion < 2) {
    //   await db.execute('ALTER TABLE players ADD COLUMN new_field TEXT');
    // }
  }

  // Player operations
  Future<PlayerModel?> getPlayer(String playerId) async {
    final db = await database;
    final maps = await db.query(
      'players',
      where: 'id = ?',
      whereArgs: [playerId],
    );
    
    if (maps.isEmpty) return null;
    return PlayerModel.fromMap(maps.first);
  }

  Future<String> createPlayer(PlayerModel player) async {
    final db = await database;
    await db.insert('players', player.toMap());
    return player.id;
  }

  Future<void> updatePlayer(PlayerModel player) async {
    final db = await database;
    await db.update(
      'players',
      player.toMap(),
      where: 'id = ?',
      whereArgs: [player.id],
    );
  }

  // Inventory operations
  Future<List<InventoryItemModel>> getInventoryItems(String playerId) async {
    final db = await database;
    final maps = await db.query(
      'inventory_items',
      where: 'player_id = ?',
      whereArgs: [playerId],
    );
    
    return maps.map((map) => InventoryItemModel.fromMap(map)).toList();
  }

  Future<void> addInventoryItem(InventoryItemModel item) async {
    final db = await database;
    await db.insert('inventory_items', item.toMap());
  }

  Future<void> updateInventoryItem(InventoryItemModel item) async {
    final db = await database;
    await db.update(
      'inventory_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<void> removeInventoryItem(String itemId) async {
    final db = await database;
    await db.delete(
      'inventory_items',
      where: 'id = ?',
      whereArgs: [itemId],
    );
  }

  // Achievement operations
  Future<List<AchievementModel>> getAchievements(String playerId) async {
    final db = await database;
    final maps = await db.query(
      'achievements',
      where: 'player_id = ?',
      whereArgs: [playerId],
    );
    
    return maps.map((map) => AchievementModel.fromMap(map)).toList();
  }

  Future<void> updateAchievement(AchievementModel achievement) async {
    final db = await database;
    await db.update(
      'achievements',
      achievement.toMap(),
      where: 'id = ?',
      whereArgs: [achievement.id],
    );
  }

  // Level operations
  Future<List<LevelModel>> getLevels(String playerId) async {
    final db = await database;
    final maps = await db.query(
      'levels',
      where: 'player_id = ?',
      whereArgs: [playerId],
      orderBy: 'level_number ASC',
    );
    
    return maps.map((map) => LevelModel.fromMap(map)).toList();
  }

  Future<void> updateLevel(LevelModel level) async {
    final db = await database;
    await db.update(
      'levels',
      level.toMap(),
      where: 'id = ?',
      whereArgs: [level.id],
    );
  }

  // Statistics operations
  Future<GameStatisticsModel?> getGameStatistics(String playerId) async {
    final db = await database;
    final maps = await db.query(
      'game_statistics',
      where: 'player_id = ?',
      whereArgs: [playerId],
    );
    
    if (maps.isEmpty) return null;
    return GameStatisticsModel.fromMap(maps.first);
  }

  Future<void> updateGameStatistics(GameStatisticsModel statistics) async {
    final db = await database;
    await db.update(
      'game_statistics',
      statistics.toMap(),
      where: 'player_id = ?',
      whereArgs: [statistics.playerId],
    );
  }

  // High score operations
  Future<List<Map<String, dynamic>>> getHighScores({int limit = 10}) async {
    final db = await database;
    return await db.query(
      'high_scores',
      orderBy: 'score DESC',
      limit: limit,
    );
  }

  Future<void> addHighScore(String playerId, int score, String? levelId) async {
    final db = await database;
    await db.insert('high_scores', {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'player_id': playerId,
      'score': score,
      'level_id': levelId,
      'achieved_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}