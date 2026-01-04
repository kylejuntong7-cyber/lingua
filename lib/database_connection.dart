import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Handles SQLite database connection and initialization
class DatabaseConnection {
  static final DatabaseConnection _instance = DatabaseConnection._internal();
  static Database? _database;
  static bool _isInitializing = false;
  static bool _ffiInitialized = false;

  DatabaseConnection._internal();

  /// Singleton instance getter
  static DatabaseConnection get instance => _instance;

  /// Initialize FFI for desktop platforms
  static void _initializeFfi() {
    if (!_ffiInitialized && !kIsWeb) {
      if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
        // Initialize FFI
        sqfliteFfiInit();
        // Set the database factory
        databaseFactory = databaseFactoryFfi;
        _ffiInitialized = true;
        print('SQLite FFI initialized for desktop platform');
      }
    }
  }

  /// Get database instance, initializing if necessary
  Future<Database> get database async {
    // Initialize FFI if needed
    _initializeFfi();
    
    // Prevent multiple simultaneous initialization attempts
    if (_isInitializing && _database == null) {
      // Wait for initialization to complete
      while (_isInitializing) {
        await Future.delayed(Duration(milliseconds: 50));
      }
    }

    try {
      if (_database == null) {
        _isInitializing = true;
        _database = await _initDatabase();
        _isInitializing = false;
      }
      
      // Verify database is still valid
      if (_database != null && !_database!.isOpen) {
        _database = null;
        return await database; // Retry initialization
      }
      
      return _database!;
    } catch (e) {
      _isInitializing = false;
      print('Database initialization error: $e');
      rethrow;
    }
  }

  /// Initialize the SQLite database
  Future<Database> _initDatabase() async {
    try {
      String path = join(await getDatabasesPath(), 'japanese_learning.db');
      print('Database path: $path');

      return await openDatabase(
        path,
        version: 2, // Increased version for potential migrations
        onCreate: _createTables,
        onUpgrade: _onUpgrade,
        onOpen: (db) async {
          print('Database opened successfully');
          // Enable foreign keys
          await db.execute('PRAGMA foreign_keys = ON');
          // Ensure WAL mode for better concurrency
          await db.execute('PRAGMA journal_mode = WAL');
        },
        onConfigure: (db) async {
          // Enable foreign keys before any other operations
          await db.execute('PRAGMA foreign_keys = ON');
        },
      );
    } catch (e) {
      print('Error initializing database: $e');
      rethrow;
    }
  }

  /// Handle database upgrades
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    print('Upgrading database from version $oldVersion to $newVersion');
    
    try {
      // Handle migrations based on version
      if (oldVersion < 2) {
        // Example: Add new column or table
        // await db.execute('ALTER TABLE topic_progress ADD COLUMN last_accessed TEXT');
      }
      
      // You can add more version checks here as your app evolves
      print('Database upgrade completed successfully');
    } catch (e) {
      print('Error during database upgrade: $e');
      rethrow;
    }
  }

  /// Create all necessary tables
  Future<void> _createTables(Database db, int version) async {
    try {
      print('Creating database tables...');

      // Use a transaction for table creation to ensure atomicity
      await db.transaction((txn) async {
        // Table for topic progress
        await txn.execute('''
          CREATE TABLE IF NOT EXISTS topic_progress(
            id TEXT PRIMARY KEY,
            progress REAL NOT NULL DEFAULT 0.0 CHECK(progress >= 0.0 AND progress <= 1.0),
            total_sections INTEGER NOT NULL DEFAULT 0,
            completed_sections INTEGER NOT NULL DEFAULT 0,
            last_accessed TEXT,
            created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
            updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
        ''');
        print('topic_progress table created');

        // Table for completed sections
        await txn.execute('''
          CREATE TABLE IF NOT EXISTS completed_sections(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            topic_id TEXT NOT NULL,
            section_id TEXT NOT NULL,
            completed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
            UNIQUE(topic_id, section_id),
            FOREIGN KEY (topic_id) REFERENCES topic_progress (id) ON DELETE CASCADE
          )
        ''');
        print('completed_sections table created');

        // Table for user answers/practice results
        await txn.execute('''
          CREATE TABLE IF NOT EXISTS practice_results(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            topic_id TEXT NOT NULL,
            section_id TEXT NOT NULL,
            question_index INTEGER NOT NULL,
            selected_answer INTEGER NOT NULL,
            is_correct INTEGER NOT NULL DEFAULT 0 CHECK(is_correct IN (0, 1)),
            answered_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (topic_id) REFERENCES topic_progress (id) ON DELETE CASCADE
          )
        ''');
        print('practice_results table created');

        // Table for user statistics
        await txn.execute('''
          CREATE TABLE IF NOT EXISTS user_stats(
            id INTEGER PRIMARY KEY CHECK (id = 1), -- Ensure only one row
            total_topics INTEGER DEFAULT 0,
            completed_topics INTEGER DEFAULT 0,
            total_sections_completed INTEGER DEFAULT 0,
            total_practice_questions INTEGER DEFAULT 0,
            correct_answers INTEGER DEFAULT 0,
            study_streak INTEGER DEFAULT 0,
            longest_streak INTEGER DEFAULT 0,
            last_study_date TEXT,
            first_study_date TEXT,
            created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
            updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
        ''');
        print('user_stats table created');

        // Create indexes for better performance
        await txn.execute('''
          CREATE INDEX IF NOT EXISTS idx_completed_sections_topic 
          ON completed_sections(topic_id)
        ''');
        
        await txn.execute('''
          CREATE INDEX IF NOT EXISTS idx_practice_results_topic 
          ON practice_results(topic_id)
        ''');

        await txn.execute('''
          CREATE INDEX IF NOT EXISTS idx_practice_results_section 
          ON practice_results(topic_id, section_id)
        ''');

        // Create triggers to automatically update timestamps
        await txn.execute('''
          CREATE TRIGGER IF NOT EXISTS update_topic_progress_timestamp
          AFTER UPDATE ON topic_progress
          BEGIN
            UPDATE topic_progress SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
          END
        ''');

        await txn.execute('''
          CREATE TRIGGER IF NOT EXISTS update_user_stats_timestamp
          AFTER UPDATE ON user_stats
          BEGIN
            UPDATE user_stats SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
          END
        ''');
      });

      // Check if user stats exist, if not insert initial record
      final existingStats = await db.query('user_stats', limit: 1);
      if (existingStats.isEmpty) {
        await db.insert('user_stats', {
          'id': 1,
          'first_study_date': DateTime.now().toIso8601String(),
        });
        print('Initial user stats inserted');
      }

      print('All tables created successfully');
    } catch (e) {
      print('Error creating tables: $e');
      rethrow;
    }
  }

  /// Check if database is healthy and ready for operations
  Future<bool> isDatabaseHealthy() async {
    try {
      final db = await database;
      
      // Try a simple query
      await db.rawQuery('SELECT 1');
      
      // Check if all required tables exist
      final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name IN (?, ?, ?, ?)",
        ['topic_progress', 'completed_sections', 'practice_results', 'user_stats']
      );
      
      return tables.length == 4;
    } catch (e) {
      print('Database health check failed: $e');
      return false;
    }
  }

  /// Reset database (useful for testing or complete data wipe)
  Future<void> resetDatabase() async {
    try {
      await closeDatabase();
      String path = join(await getDatabasesPath(), 'japanese_learning.db');
      await deleteDatabase(path);
      print('Database reset successfully');
      // Database will be recreated on next access
    } catch (e) {
      print('Error resetting database: $e');
      rethrow;
    }
  }

  /// Close the database connection
  Future<void> closeDatabase() async {
    try {
      if (_database != null && _database!.isOpen) {
        await _database!.close();
        _database = null;
        print('Database connection closed');
      }
    } catch (e) {
      print('Error closing database: $e');
    }
  }

  /// Debug method to check database state
  Future<void> debugDatabaseState() async {
    try {
      final db = await database;

      print('=== DATABASE DEBUG INFO ===');
      print('Database is open: ${db.isOpen}');
      print('Database path: ${db.path}');
      print('FFI initialized: $_ffiInitialized');
      print('Platform: ${Platform.operatingSystem}');

      // Check table existence
      final tables = await db
          .rawQuery("SELECT name FROM sqlite_master WHERE type='table'");
      print('Tables: ${tables.map((t) => t['name']).join(', ')}');

      // Check topic_progress
      final topicProgressCount =
          await db.rawQuery('SELECT COUNT(*) as count FROM topic_progress');
      final topicProgressData = await db.query('topic_progress', limit: 5);
      print('Topic progress records: ${Sqflite.firstIntValue(topicProgressCount)}');
      if (topicProgressData.isNotEmpty) {
        print('Sample topic progress: ${topicProgressData.first}');
      }

      // Check completed_sections
      final completedSectionsCount =
          await db.rawQuery('SELECT COUNT(*) as count FROM completed_sections');
      print('Completed sections records: ${Sqflite.firstIntValue(completedSectionsCount)}');

      // Check practice_results
      final practiceResultsCount =
          await db.rawQuery('SELECT COUNT(*) as count FROM practice_results');
      print('Practice results records: ${Sqflite.firstIntValue(practiceResultsCount)}');

      // Check user_stats
      final userStatsData = await db.query('user_stats');
      print('User stats records: ${userStatsData.length}');
      if (userStatsData.isNotEmpty) {
        print('User stats: ${userStatsData.first}');
      }

      // Check indexes
      final indexes = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='index' AND name LIKE 'idx_%'"
      );
      print('Custom indexes: ${indexes.map((i) => i['name']).join(', ')}');

      print('=== END DEBUG INFO ===');
    } catch (e) {
      print('Error in debug database state: $e');
      rethrow;
    }
  }

  /// Vacuum the database to optimize storage
  Future<void> vacuumDatabase() async {
    try {
      final db = await database;
      await db.execute('VACUUM');
      print('Database vacuum completed');
    } catch (e) {
      print('Error vacuuming database: $e');
    }
  }

  /// Static method to manually initialize FFI (call this in main() if needed)
  static void initializeFfi() {
    _initializeFfi();
  }
}