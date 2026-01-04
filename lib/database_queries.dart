import 'package:sqflite/sqflite.dart';
import 'database_connection.dart';

/// Handles all database query operations
class DatabaseQueries {
  static final DatabaseConnection _dbConnection = DatabaseConnection.instance;

  // ========== TOPIC PROGRESS METHODS ==========

  /// Get progress for a specific topic
  static Future<double> getTopicProgress(String topicId) async {
    try {
      if (topicId.isEmpty) {
        print('Warning: Empty topicId provided to getTopicProgress');
        return 0.0;
      }

      final db = await _dbConnection.database;
      final result = await db.query(
        'topic_progress',
        where: 'id = ?',
        whereArgs: [topicId],
      );

      if (result.isNotEmpty) {
        final progress = result.first['progress'];
        return (progress as num).toDouble();
      }
      return 0.0;
    } catch (e) {
      print('Error getting topic progress for $topicId: $e');
      return 0.0;
    }
  }

  /// Set progress for a specific topic
  static Future<void> setTopicProgress(String topicId, double progress) async {
    try {
      if (topicId.isEmpty) {
        throw ArgumentError('Topic ID cannot be empty');
      }

      if (progress < 0.0 || progress > 1.0) {
        throw ArgumentError('Progress must be between 0.0 and 1.0');
      }

      final db = await _dbConnection.database;
      await db.insert(
        'topic_progress',
        {
          'id': topicId,
          'progress': progress,
          'updated_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      print('Progress saved for $topicId: $progress');
    } catch (e) {
      print('Error setting topic progress for $topicId: $e');
      rethrow;
    }
  }

  // ========== COMPLETED SECTIONS METHODS ==========

  /// Check if a section is completed
  static Future<bool> isSectionCompleted(String topicId, String sectionId) async {
    try {
      if (topicId.isEmpty || sectionId.isEmpty) {
        print('Warning: Empty topicId or sectionId provided to isSectionCompleted');
        return false;
      }

      final db = await _dbConnection.database;
      final result = await db.query(
        'completed_sections',
        where: 'topic_id = ? AND section_id = ?',
        whereArgs: [topicId, sectionId],
      );
      return result.isNotEmpty;
    } catch (e) {
      print('Error checking if section is completed: $e');
      return false;
    }
  }

  /// Mark a section as completed
  static Future<void> markSectionCompleted(String topicId, String sectionId) async {
    try {
      if (topicId.isEmpty || sectionId.isEmpty) {
        throw ArgumentError('Topic ID and Section ID cannot be empty');
      }

      final db = await _dbConnection.database;
      await db.insert(
        'completed_sections',
        {
          'topic_id': topicId,
          'section_id': sectionId,
          'completed_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      print('Section marked as completed: $topicId - $sectionId');
    } catch (e) {
      print('Error marking section completed: $e');
      rethrow;
    }
  }

  /// Get count of completed sections for a topic
  static Future<int> getCompletedSectionsCount(String topicId) async {
    try {
      if (topicId.isEmpty) {
        print('Warning: Empty topicId provided to getCompletedSectionsCount');
        return 0;
      }

      final db = await _dbConnection.database;
      final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM completed_sections WHERE topic_id = ?',
        [topicId],
      );
      return Sqflite.firstIntValue(result) ?? 0;
    } catch (e) {
      print('Error getting completed sections count: $e');
      return 0;
    }
  }

  // ========== PRACTICE RESULTS METHODS ==========

  /// Save practice result to database
  static Future<void> savePracticeResult({
    required String topicId,
    required String sectionId,
    required int questionIndex,
    required int selectedAnswer,
    required bool isCorrect,
  }) async {
    try {
      if (topicId.isEmpty || sectionId.isEmpty) {
        throw ArgumentError('Topic ID and Section ID cannot be empty');
      }

      final db = await _dbConnection.database;
      await db.insert('practice_results', {
        'topic_id': topicId,
        'section_id': sectionId,
        'question_index': questionIndex,
        'selected_answer': selectedAnswer,
        'is_correct': isCorrect ? 1 : 0, // Convert boolean to integer
        'answered_at': DateTime.now().toIso8601String(),
      });
      print(
          'Practice result saved: $topicId - $sectionId - Q$questionIndex - ${isCorrect ? 'Correct' : 'Incorrect'}');
    } catch (e) {
      print('Error saving practice result: $e');
      rethrow;
    }
  }

  /// Get practice statistics for a topic
  static Future<Map<String, dynamic>> getPracticeStats(String topicId) async {
    try {
      if (topicId.isEmpty) {
        print('Warning: Empty topicId provided to getPracticeStats');
        return {'total': 0, 'correct': 0, 'accuracy': 0};
      }

      final db = await _dbConnection.database;
      final result = await db.rawQuery('''
        SELECT 
          COUNT(*) as total_questions,
          SUM(CASE WHEN is_correct = 1 THEN 1 ELSE 0 END) as correct_answers
        FROM practice_results 
        WHERE topic_id = ?
      ''', [topicId]);

      if (result.isNotEmpty) {
        final row = result.first;
        final total = (row['total_questions'] as int?) ?? 0;
        final correct = (row['correct_answers'] as int?) ?? 0;
        return {
          'total': total,
          'correct': correct,
          'accuracy': total > 0 ? (correct / total * 100).round() : 0,
        };
      }
      return {'total': 0, 'correct': 0, 'accuracy': 0};
    } catch (e) {
      print('Error getting practice stats: $e');
      return {'total': 0, 'correct': 0, 'accuracy': 0};
    }
  }

  // ========== USER STATISTICS METHODS ==========

  /// Get user statistics
  static Future<Map<String, dynamic>> getUserStats() async {
    try {
      final db = await _dbConnection.database;
      final result = await db.query('user_stats', limit: 1);

      if (result.isNotEmpty) {
        return Map<String, dynamic>.from(result.first);
      }

      // If no stats exist, create initial record
      await db.insert('user_stats', {
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });

      // Return the newly created record
      final newResult = await db.query('user_stats', limit: 1);
      return Map<String, dynamic>.from(newResult.first);
    } catch (e) {
      print('Error getting user stats: $e');
      return {
        'total_sections_completed': 0,
        'total_practice_questions': 0,
        'correct_answers': 0,
        'study_streak': 0,
      };
    }
  }

  /// Update user statistics
  static Future<void> updateUserStats() async {
    try {
      final db = await _dbConnection.database;

      // Get total completed sections
      final completedSections =
          await db.rawQuery('SELECT COUNT(*) as count FROM completed_sections');
      final totalCompleted = Sqflite.firstIntValue(completedSections) ?? 0;

      // Get practice stats
      final practiceStats = await db.rawQuery('''
        SELECT 
          COUNT(*) as total_questions,
          SUM(CASE WHEN is_correct = 1 THEN 1 ELSE 0 END) as correct_answers
        FROM practice_results
      ''');

      final totalQuestions =
          (practiceStats.first['total_questions'] as int?) ?? 0;
      final correctAnswers =
          (practiceStats.first['correct_answers'] as int?) ?? 0;

      // Ensure user_stats record exists
      final existingStats = await db.query('user_stats', limit: 1);
      if (existingStats.isEmpty) {
        await db.insert('user_stats', {
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      // Update stats
      final rowsAffected = await db.update('user_stats', {
        'total_sections_completed': totalCompleted,
        'total_practice_questions': totalQuestions,
        'correct_answers': correctAnswers,
        'last_study_date': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });

      print('User stats updated. Rows affected: $rowsAffected');
    } catch (e) {
      print('Error updating user stats: $e');
      rethrow;
    }
  }

  // ========== UTILITY METHODS ==========

  /// Clear all data from the database
  static Future<void> clearAllData() async {
    try {
      final db = await _dbConnection.database;
      await db.delete('topic_progress');
      await db.delete('completed_sections');
      await db.delete('practice_results');
      await db.update('user_stats', {
        'total_sections_completed': 0,
        'total_practice_questions': 0,
        'correct_answers': 0,
        'study_streak': 0,
        'updated_at': DateTime.now().toIso8601String(),
      });
      print('All data cleared successfully');
    } catch (e) {
      print('Error clearing all data: $e');
      rethrow;
    }
  }

  /// Get all topic progress records
  static Future<List<Map<String, dynamic>>> getAllTopicProgress() async {
    try {
      final db = await _dbConnection.database;
      return await db.query('topic_progress', orderBy: 'updated_at DESC');
    } catch (e) {
      print('Error getting all topic progress: $e');
      return [];
    }
  }

  /// Get completed sections for a topic
  static Future<List<Map<String, dynamic>>> getCompletedSections(String topicId) async {
    try {
      if (topicId.isEmpty) {
        print('Warning: Empty topicId provided to getCompletedSections');
        return [];
      }

      final db = await _dbConnection.database;
      return await db.query(
        'completed_sections',
        where: 'topic_id = ?',
        whereArgs: [topicId],
        orderBy: 'completed_at DESC',
      );
    } catch (e) {
      print('Error getting completed sections: $e');
      return [];
    }
  }

  /// Get practice results for a topic
  static Future<List<Map<String, dynamic>>> getPracticeResults(String topicId) async {
    try {
      if (topicId.isEmpty) {
        print('Warning: Empty topicId provided to getPracticeResults');
        return [];
      }

      final db = await _dbConnection.database;
      return await db.query(
        'practice_results',
        where: 'topic_id = ?',
        whereArgs: [topicId],
        orderBy: 'answered_at DESC',
      );
    } catch (e) {
      print('Error getting practice results: $e');
      return [];
    }
  }

  /// Delete topic progress
  static Future<void> deleteTopicProgress(String topicId) async {
    try {
      if (topicId.isEmpty) {
        throw ArgumentError('Topic ID cannot be empty');
      }

      final db = await _dbConnection.database;
      await db.delete('topic_progress', where: 'id = ?', whereArgs: [topicId]);
      print('Topic progress deleted for: $topicId');
    } catch (e) {
      print('Error deleting topic progress: $e');
      rethrow;
    }
  }

  /// Delete completed sections for a topic
  static Future<void> deleteCompletedSections(String topicId) async {
    try {
      if (topicId.isEmpty) {
        throw ArgumentError('Topic ID cannot be empty');
      }

      final db = await _dbConnection.database;
      await db.delete('completed_sections', where: 'topic_id = ?', whereArgs: [topicId]);
      print('Completed sections deleted for: $topicId');
    } catch (e) {
      print('Error deleting completed sections: $e');
      rethrow;
    }
  }

  /// Delete practice results for a topic
  static Future<void> deletePracticeResults(String topicId) async {
    try {
      if (topicId.isEmpty) {
        throw ArgumentError('Topic ID cannot be empty');
      }

      final db = await _dbConnection.database;
      await db.delete('practice_results', where: 'topic_id = ?', whereArgs: [topicId]);
      print('Practice results deleted for: $topicId');
    } catch (e) {
      print('Error deleting practice results: $e');
      rethrow;
    }
  }
}