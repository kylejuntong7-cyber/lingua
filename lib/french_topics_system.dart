import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:lingua/custom_text.dart';

// Progress Manager using SharedPreferences
class ProgressManager {
  static const String _progressPrefix = 'french_topic_progress_';
  static const String _sectionPrefix = 'french_section_completed_';
  static const String _practicePrefix = 'french_practice_stats_';
  static const String _userStatsKey = 'french_user_stats';
  static const String _lessonUnlockedPrefix = 'french_lesson_unlocked_';

  static Future<double> getProgress(String topicId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getDouble('$_progressPrefix$topicId') ?? 0.0;
    } catch (e) {
      print('Error in ProgressManager.getProgress: $e');
      return 0.0;
    }
  }

  static Future<void> setProgress(String topicId, double progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('$_progressPrefix$topicId', progress);
    } catch (e) {
      print('Error in ProgressManager.setProgress: $e');
      rethrow;
    }
  }

  static Future<bool> isSectionCompleted(
      String topicId, String sectionId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('$_sectionPrefix${topicId}_$sectionId') ?? false;
    } catch (e) {
      print('Error in ProgressManager.isSectionCompleted: $e');
      return false;
    }
  }

  static Future<void> markSectionCompleted(
      String topicId, String sectionId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('$_sectionPrefix${topicId}_$sectionId', true);
    } catch (e) {
      print('Error in ProgressManager.markSectionCompleted: $e');
      rethrow;
    }
  }

  static Future<int> getCompletedSectionsCount(String topicId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      int count = 0;

      for (final key in keys) {
        if (key.startsWith('$_sectionPrefix$topicId') &&
            prefs.getBool(key) == true) {
          count++;
        }
      }

      return count;
    } catch (e) {
      print('Error in ProgressManager.getCompletedSectionsCount: $e');
      return 0;
    }
  }

  static Future<void> updateTopicProgress(
      String topicId, int totalSections) async {
    try {
      if (totalSections <= 0) {
        throw ArgumentError('Total sections must be greater than 0');
      }

      final completed = await getCompletedSectionsCount(topicId);
      final progress = completed / totalSections;
      await setProgress(topicId, progress);
      await updateUserStats();

      print(
          'Topic progress updated: $topicId - $completed/$totalSections = ${(progress * 100).toInt()}%');
    } catch (e) {
      print('Error in ProgressManager.updateTopicProgress: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getPracticeStats(String topicId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final statsJson = prefs.getString('$_practicePrefix$topicId');

      if (statsJson == null) {
        return {'total': 0, 'correct': 0, 'accuracy': 0};
      }

      return Map<String, dynamic>.from(jsonDecode(statsJson));
    } catch (e) {
      print('Error in ProgressManager.getPracticeStats: $e');
      return {'total': 0, 'correct': 0, 'accuracy': 0};
    }
  }

  static Future<void> updatePracticeStats(
      String topicId, bool isCorrect) async {
    try {
      final stats = await getPracticeStats(topicId);
      stats['total'] = (stats['total'] ?? 0) + 1;
      if (isCorrect) {
        stats['correct'] = (stats['correct'] ?? 0) + 1;
      }

      final accuracy = stats['total'] > 0
          ? ((stats['correct'] / stats['total']) * 100).round()
          : 0;
      stats['accuracy'] = accuracy;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('$_practicePrefix$topicId', jsonEncode(stats));
    } catch (e) {
      print('Error in ProgressManager.updatePracticeStats: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getUserStats() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final statsJson = prefs.getString(_userStatsKey);

      if (statsJson == null) {
        return {
          'completedTopics': 0,
          'totalSections': 0,
          'totalPracticeQuestions': 0,
          'overallAccuracy': 0,
        };
      }

      return Map<String, dynamic>.from(jsonDecode(statsJson));
    } catch (e) {
      print('Error in ProgressManager.getUserStats: $e');
      return {
        'completedTopics': 0,
        'totalSections': 0,
        'totalPracticeQuestions': 0,
        'overallAccuracy': 0,
      };
    }
  }

  static Future<void> updateUserStats() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();

      int completedTopics = 0;
      int totalSections = 0;
      int totalPractice = 0;
      int correctPractice = 0;

      for (final key in keys) {
        if (key.startsWith(_progressPrefix)) {
          final progress = prefs.getDouble(key) ?? 0.0;
          if (progress >= 1.0) {
            completedTopics++;
          }
        }

        if (key.startsWith(_sectionPrefix) && prefs.getBool(key) == true) {
          totalSections++;
        }

        if (key.startsWith(_practicePrefix)) {
          final statsJson = prefs.getString(key);
          if (statsJson != null) {
            final stats = jsonDecode(statsJson);
            totalPractice += (stats['total'] ?? 0) as int;
            correctPractice += (stats['correct'] ?? 0) as int;
          }
        }
      }

      final overallAccuracy = totalPractice > 0
          ? ((correctPractice / totalPractice) * 100).round()
          : 0;

      final userStats = {
        'completedTopics': completedTopics,
        'totalSections': totalSections,
        'totalPracticeQuestions': totalPractice,
        'overallAccuracy': overallAccuracy,
      };

      await prefs.setString(_userStatsKey, jsonEncode(userStats));
    } catch (e) {
      print('Error in ProgressManager.updateUserStats: $e');
      rethrow;
    }
  }

  static Future<List<Map<String, dynamic>>> getAllTopicProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      final List<Map<String, dynamic>> progressList = [];

      for (final key in keys) {
        if (key.startsWith(_progressPrefix)) {
          final topicId = key.substring(_progressPrefix.length);
          final progress = prefs.getDouble(key) ?? 0.0;

          progressList.add({
            'topicId': topicId,
            'progress': progress,
          });
        }
      }

      return progressList;
    } catch (e) {
      print('Error in ProgressManager.getAllTopicProgress: $e');
      return [];
    }
  }

  // NEW: Lesson unlocking system
  static Future<bool> isLessonUnlocked(int lessonIndex) async {
    try {
      // Lesson 1 is always unlocked
      if (lessonIndex == 0) return true;

      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('$_lessonUnlockedPrefix$lessonIndex') ?? false;
    } catch (e) {
      print('Error in isLessonUnlocked: $e');
      return false;
    }
  }

  static Future<void> unlockLesson(int lessonIndex) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('$_lessonUnlockedPrefix$lessonIndex', true);
      print('Lesson $lessonIndex unlocked');
    } catch (e) {
      print('Error in unlockLesson: $e');
      rethrow;
    }
  }

  // Check if previous lesson is completed
  static Future<bool> isPreviousLessonCompleted(
      int currentLessonIndex, List<String> previousLessonTopicIds) async {
    try {
      if (currentLessonIndex == 0) return true;

      // Check if all topics in previous lesson are completed
      for (final topicId in previousLessonTopicIds) {
        final progress = await getProgress(topicId);
        if (progress < 1.0) {
          return false;
        }
      }

      return true;
    } catch (e) {
      print('Error in isPreviousLessonCompleted: $e');
      return false;
    }
  }

  // Check if a specific topic is unlocked (sequential within a lesson)
  static Future<bool> isTopicUnlocked(
      String topicId, List<TopicContent> allTopics) async {
    try {
      final topicIndex = allTopics.indexWhere((t) => t.id == topicId);
      if (topicIndex == -1) return false;

      // First topic is always unlocked
      if (topicIndex == 0) return true;

      // Check if previous topic is completed
      final previousTopic = allTopics[topicIndex - 1];
      final previousProgress = await getProgress(previousTopic.id);

      return previousProgress >= 1.0;
    } catch (e) {
      print('Error in isTopicUnlocked: $e');
      return false;
    }
  }

  static Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys().toList();

      for (final key in keys) {
        if (key.startsWith(_progressPrefix) ||
            key.startsWith(_sectionPrefix) ||
            key.startsWith(_practicePrefix) ||
            key.startsWith(_lessonUnlockedPrefix) ||
            key == _userStatsKey) {
          await prefs.remove(key);
        }
      }

      print('All French progress data cleared');
    } catch (e) {
      print('Error in ProgressManager.clearAllData: $e');
      rethrow;
    }
  }

  static Future<void> debugSharedPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();

      print('=== French SharedPreferences Debug ===');
      print('Total keys: ${keys.length}');

      for (final key in keys) {
        if (key.startsWith(_progressPrefix) ||
            key.startsWith(_sectionPrefix) ||
            key.startsWith(_practicePrefix) ||
            key.startsWith(_lessonUnlockedPrefix) ||
            key == _userStatsKey) {
          print('$key: ${prefs.get(key)}');
        }
      }
      print('======================================');
    } catch (e) {
      print('Error in debugSharedPreferences: $e');
    }
  }
}

// Topic Content Models
class TopicContent {
  final String id;
  final String title;
  final String description;
  final List<ContentSection> sections;
  final Color color;
  final IconData icon;

  TopicContent({
    required this.id,
    required this.title,
    required this.description,
    required this.sections,
    required this.color,
    required this.icon,
  });
}

class ContentSection {
  final String id;
  final String title;
  final String content;
  final List<ExampleItem>? examples;
  final List<PracticeItem>? practice;
  final String? audioText;
  final List<String>? vocabulary;

  ContentSection({
    required this.id,
    required this.title,
    required this.content,
    this.examples,
    this.practice,
    this.audioText,
    this.vocabulary,
  });
}

class ExampleItem {
  final String french;
  final String romaji;
  final String english;

  ExampleItem({
    required this.french,
    required this.romaji,
    required this.english,
  });
}

class PracticeItem {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  PracticeItem({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

// Topics Selection Screen with Sequential Learning
class TopicsSelectionScreen extends StatefulWidget {
  final List<TopicContent> topics;

  const TopicsSelectionScreen({super.key, required this.topics});

  @override
  _TopicsSelectionScreenState createState() => _TopicsSelectionScreenState();
}

class _TopicsSelectionScreenState extends State<TopicsSelectionScreen> {
  Map<String, double> _topicProgress = {};
  Map<String, Map<String, dynamic>> _topicStats = {};
  Map<String, bool> _topicUnlocked = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAllProgress();
  }

  Future<void> _loadAllProgress() async {
    try {
      print('Loading progress for all French topics...');

      Map<String, double> progressMap = {};
      Map<String, Map<String, dynamic>> statsMap = {};
      Map<String, bool> unlockedMap = {};

      for (int i = 0; i < widget.topics.length; i++) {
        final topic = widget.topics[i];
        final progress = await ProgressManager.getProgress(topic.id);
        final stats = await ProgressManager.getPracticeStats(topic.id);
        final isUnlocked =
            await ProgressManager.isTopicUnlocked(topic.id, widget.topics);

        progressMap[topic.id] = progress;
        statsMap[topic.id] = stats;
        unlockedMap[topic.id] = isUnlocked;

        print('Topic ${topic.id}: progress=$progress, unlocked=$isUnlocked');
      }

      if (mounted) {
        setState(() {
          _topicProgress = progressMap;
          _topicStats = statsMap;
          _topicUnlocked = unlockedMap;
          _isLoading = false;
        });
      }

      print('All French progress loaded successfully');
    } catch (e, stackTrace) {
      print('Error loading all French progress: $e');
      print('Stack trace: $stackTrace');

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: CustomText('Error loading progress data'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _refreshProgress() async {
    await _loadAllProgress();
  }

  void _navigateToTopic(TopicContent topic, bool isUnlocked) async {
    if (!isUnlocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.lock, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: CustomText(
                    'Complete the previous topic to unlock this one'),
              ),
            ],
          ),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TopicContentScreen(topic: topic),
      ),
    );

    if (result == true || result == null) {
      await _refreshProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        title: CustomText('French Learning Topics'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey[800],
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _refreshProgress,
            tooltip: 'Refresh Progress',
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0055A4)),
              ),
            )
          : RefreshIndicator(
              onRefresh: _refreshProgress,
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: widget.topics.length,
                itemBuilder: (context, index) {
                  final topic = widget.topics[index];
                  final progress = _topicProgress[topic.id] ?? 0.0;
                  final stats = _topicStats[topic.id] ??
                      {'total': 0, 'correct': 0, 'accuracy': 0};
                  final isUnlocked = _topicUnlocked[topic.id] ?? false;

                  return _buildTopicCard(topic, progress, stats, isUnlocked);
                },
              ),
            ),
    );
  }

  Widget _buildTopicCard(TopicContent topic, double progress,
      Map<String, dynamic> stats, bool isUnlocked) {
    final isCompleted = progress >= 1.0;
    final hasStarted = progress > 0.0;

    return Opacity(
      opacity: isUnlocked ? 1.0 : 0.6,
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        child: Material(
          elevation: isUnlocked ? 2 : 0,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            onTap: () => _navigateToTopic(topic, isUnlocked),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    isUnlocked ? Colors.white : Colors.grey[200]!,
                    isUnlocked
                        ? topic.color.withOpacity(0.05)
                        : Colors.grey[300]!,
                  ],
                ),
                border: !isUnlocked
                    ? Border.all(color: Colors.grey[400]!, width: 2)
                    : null,
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isUnlocked
                                    ? topic.color.withOpacity(0.1)
                                    : Colors.grey[400],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                isUnlocked ? topic.icon : Icons.lock,
                                color: isUnlocked ? topic.color : Colors.grey,
                                size: 24,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CustomText(
                                          topic.title,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: isUnlocked
                                                ? Colors.grey[800]
                                                : Colors.grey[600],
                                          ),
                                        ),
                                      ),
                                      if (!isUnlocked)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[400],
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(Icons.lock,
                                                  size: 12,
                                                  color: Colors.white),
                                              SizedBox(width: 4),
                                              CustomText(
                                                'Locked',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      else if (isCompleted)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.green.withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(Icons.check_circle,
                                                  color: Colors.green,
                                                  size: 16),
                                              SizedBox(width: 4),
                                              CustomText(
                                                'Completed',
                                                style: TextStyle(
                                                  color: Colors.green,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      else if (hasStarted)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.orange.withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: CustomText(
                                            'In Progress',
                                            style: TextStyle(
                                              color: Colors.orange,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  CustomText(
                                    topic.description,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isUnlocked
                                          ? Colors.grey[600]
                                          : Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (isUnlocked && hasStarted) ...[
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                'Progress',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700],
                                ),
                              ),
                              CustomText(
                                '${(progress * 100).toInt()}%',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: topic.color,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Container(
                            height: 6,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: progress,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: topic.color,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                        ],
                        if (isUnlocked) ...[
                          SizedBox(height: hasStarted ? 0 : 16),
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Icon(Icons.book_outlined,
                                        size: 16, color: Colors.grey[600]),
                                    SizedBox(width: 6),
                                    CustomText(
                                      '${topic.sections.length} sections',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (stats['total'] > 0) ...[
                                Row(
                                  children: [
                                    Icon(Icons.quiz_outlined,
                                        size: 16, color: Colors.grey[600]),
                                    SizedBox(width: 6),
                                    CustomText(
                                      '${stats['correct']}/${stats['total']}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => _navigateToTopic(topic, true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: topic.color,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: CustomText(
                                isCompleted
                                    ? 'Review Topic'
                                    : hasStarted
                                        ? 'Continue Learning'
                                        : 'Start Learning',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(Icons.info_outline,
                                  size: 16, color: Colors.grey[600]),
                              SizedBox(width: 6),
                              Expanded(
                                child: CustomText(
                                  'Complete previous topic to unlock',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Topic Content Screen (checks unlocked status)
class TopicContentScreen extends StatefulWidget {
  final TopicContent topic;

  const TopicContentScreen({super.key, required this.topic});

  @override
  _TopicContentScreenState createState() => _TopicContentScreenState();
}

class _TopicContentScreenState extends State<TopicContentScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentSection = 0;
  late AnimationController _progressAnimationController;
  late Animation<double> _progressAnimation;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _progressAnimationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressAnimationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _progressAnimationController.dispose();
    super.dispose();
  }

  void _nextSection() {
    if (_currentSection < widget.topic.sections.length - 1) {
      setState(() {
        _currentSection++;
      });
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousSection() {
    if (_currentSection > 0) {
      setState(() {
        _currentSection--;
      });
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _markSectionComplete() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final sectionId = widget.topic.sections[_currentSection].id;

      await ProgressManager.markSectionCompleted(widget.topic.id, sectionId);
      await ProgressManager.updateTopicProgress(
          widget.topic.id, widget.topic.sections.length);
      await ProgressManager.updateUserStats();

      _progressAnimationController.forward(from: 0);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                CustomText('Section completed!'),
              ],
            ),
            backgroundColor: widget.topic.color,
            behavior: SnackBarBehavior.floating,
          ),
        );

        final progress = await ProgressManager.getProgress(widget.topic.id);
        if (progress >= 1.0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.celebration, color: Colors.white),
                  SizedBox(width: 8),
                  CustomText('🎉 Topic completed! Bien fait!'),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      print('Error marking section complete: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: CustomText('Error saving progress. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: widget.topic.color,
            foregroundColor: Colors.white,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Navigator.pop(context, true),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: CustomText(
                '',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.topic.color,
                      widget.topic.color.withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                widget.topic.icon,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    widget.topic.title,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  CustomText(
                                    widget.topic.description,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.of(context).size.height - 100,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          'Section ${_currentSection + 1} of ${widget.topic.sections.length}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: widget.topic.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: CustomText(
                            widget.topic.sections[_currentSection].title,
                            style: TextStyle(
                              color: widget.topic.color,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentSection = index;
                        });
                      },
                      itemCount: widget.topic.sections.length,
                      itemBuilder: (context, index) {
                        return _buildSectionContent(
                            widget.topic.sections[index]);
                      },
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        if (_currentSection > 0)
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _isLoading ? null : _previousSection,
                              icon: Icon(Icons.arrow_back_ios, size: 16),
                              label: CustomText('Previous'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: widget.topic.color,
                                side: BorderSide(color: widget.topic.color),
                                padding: EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        if (_currentSection > 0) SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _isLoading
                                ? null
                                : () async {
                                    await _markSectionComplete();
                                    if (_currentSection <
                                        widget.topic.sections.length - 1) {
                                      _nextSection();
                                    }
                                  },
                            icon: _isLoading
                                ? SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  )
                                : Icon(
                                    _currentSection <
                                            widget.topic.sections.length - 1
                                        ? Icons.arrow_forward_ios
                                        : Icons.check,
                                    size: 16),
                            label: CustomText(_currentSection <
                                    widget.topic.sections.length - 1
                                ? 'Complete & Next'
                                : 'Complete'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.topic.color,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 12),
                              elevation: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionContent(ContentSection section) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            section.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: CustomText(
              section.content,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.grey[700],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (section.examples != null && section.examples!.isNotEmpty) ...[
            _buildSectionHeader('Examples', Icons.lightbulb_outline),
            SizedBox(height: 12),
            ...section.examples!.map((example) => _buildExampleCard(example)),
            SizedBox(height: 20),
          ],
          if (section.vocabulary != null && section.vocabulary!.isNotEmpty) ...[
            _buildSectionHeader('Key Vocabulary', Icons.book_outlined),
            SizedBox(height: 12),
            _buildVocabularyGrid(section.vocabulary!),
            SizedBox(height: 20),
          ],
          if (section.practice != null && section.practice!.isNotEmpty) ...[
            _buildSectionHeader('Practice Questions', Icons.quiz_outlined),
            SizedBox(height: 12),
            ...section.practice!.asMap().entries.map((entry) =>
                _buildPracticeCard(entry.value, entry.key, section.id)),
            SizedBox(height: 20),
          ],
          SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: widget.topic.color, size: 20),
        SizedBox(width: 8),
        CustomText(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
      ],
    );
  }

  Widget _buildExampleCard(ExampleItem example) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.topic.color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: widget.topic.color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            example.french,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 4),
          CustomText(
            example.romaji,
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          CustomText(
            example.english,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabularyGrid(List<String> vocabulary) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: vocabulary
            .map((word) => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.topic.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomText(
                    word,
                    style: TextStyle(
                      color: widget.topic.color,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildPracticeCard(
      PracticeItem practice, int index, String sectionId) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: PracticeQuestionWidget(
        practice: practice,
        topicColor: widget.topic.color,
        topicId: widget.topic.id,
        onAnswered: (isCorrect) async {
          await ProgressManager.updatePracticeStats(widget.topic.id, isCorrect);
        },
      ),
    );
  }
}

// Practice Question Widget (unchanged from original)
class PracticeQuestionWidget extends StatefulWidget {
  final PracticeItem practice;
  final Color topicColor;
  final String topicId;
  final Function(bool) onAnswered;

  const PracticeQuestionWidget({
    super.key,
    required this.practice,
    required this.topicColor,
    required this.topicId,
    required this.onAnswered,
  });

  @override
  _PracticeQuestionWidgetState createState() => _PracticeQuestionWidgetState();
}

class _PracticeQuestionWidgetState extends State<PracticeQuestionWidget> {
  int? _selectedAnswer;
  bool _showResult = false;

  void _selectAnswer(int index) {
    if (_showResult) return;

    setState(() {
      _selectedAnswer = index;
      _showResult = true;
    });

    widget.onAnswered(index == widget.practice.correctAnswer);
  }

  void _resetQuestion() {
    setState(() {
      _selectedAnswer = null;
      _showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          widget.practice.question,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 12),
        ...widget.practice.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = _selectedAnswer == index;
          final isCorrect = index == widget.practice.correctAnswer;

          Color? backgroundColor;
          Color? textColor;
          IconData? icon;

          if (_showResult) {
            if (isCorrect) {
              backgroundColor = Colors.green.withOpacity(0.1);
              textColor = Colors.green;
              icon = Icons.check_circle;
            } else if (isSelected && !isCorrect) {
              backgroundColor = Colors.red.withOpacity(0.1);
              textColor = Colors.red;
              icon = Icons.cancel;
            }
          } else if (isSelected) {
            backgroundColor = widget.topicColor.withOpacity(0.1);
            textColor = widget.topicColor;
          }

          return Container(
            margin: EdgeInsets.only(bottom: 8),
            child: InkWell(
              onTap: () => _selectAnswer(index),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: backgroundColor ?? Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _showResult && isCorrect
                        ? Colors.green
                        : _showResult && isSelected && !isCorrect
                            ? Colors.red
                            : isSelected
                                ? widget.topicColor
                                : Colors.grey[300]!,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: textColor?.withOpacity(0.2) ?? Colors.grey[200],
                      ),
                      child: Center(
                        child: _showResult &&
                                (isCorrect || (isSelected && !isCorrect))
                            ? Icon(icon, size: 16, color: textColor)
                            : CustomText(
                                String.fromCharCode(65 + index),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: textColor ?? Colors.grey[600],
                                ),
                              ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomText(
                        option,
                        style: TextStyle(
                          fontSize: 14,
                          color: textColor ?? Colors.grey[700],
                          fontWeight: _showResult && isCorrect
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        if (_showResult) ...[
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: Colors.blue, size: 16),
                    SizedBox(width: 6),
                    CustomText(
                      'Explanation',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                CustomText(
                  widget.practice.explanation,
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          TextButton.icon(
            onPressed: _resetQuestion,
            icon: Icon(Icons.refresh, size: 16),
            label: CustomText('Try Again'),
            style: TextButton.styleFrom(
              foregroundColor: widget.topicColor,
              padding: EdgeInsets.symmetric(horizontal: 0),
            ),
          ),
        ],
      ],
    );
  }
}

// User Stats Screen
class UserStatsScreen extends StatefulWidget {
  const UserStatsScreen({super.key});

  @override
  _UserStatsScreenState createState() => _UserStatsScreenState();
}

class _UserStatsScreenState extends State<UserStatsScreen> {
  Map<String, dynamic> _userStats = {};
  List<Map<String, dynamic>> _topicProgress = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserStats();
  }

  Future<void> _loadUserStats() async {
    try {
      final userStats = await ProgressManager.getUserStats();
      final allProgress = await ProgressManager.getAllTopicProgress();

      setState(() {
        _userStats = userStats;
        _topicProgress = allProgress;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading user stats: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        title: CustomText('Your Progress'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey[800],
        elevation: 0,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadUserStats,
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Topics Completed',
                            '${_userStats['completedTopics'] ?? 0}',
                            Icons.check_circle,
                            Colors.green,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Total Sections',
                            '${_userStats['totalSections'] ?? 0}',
                            Icons.book,
                            Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Practice Questions',
                            '${_userStats['totalPracticeQuestions'] ?? 0}',
                            Icons.quiz,
                            Colors.orange,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Overall Accuracy',
                            '${_userStats['overallAccuracy'] ?? 0}%',
                            Icons.trending_up,
                            Colors.purple,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    CustomText(
                      'Topic Progress',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 16),
                    if (_topicProgress.isEmpty)
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomText(
                          'No progress data available yet. Start learning!',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    else
                      ...(_topicProgress
                          .map((topic) => _buildTopicProgressCard(topic))),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          SizedBox(height: 12),
          CustomText(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          CustomText(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicProgressCard(Map<String, dynamic> topic) {
    final progress = topic['progress']?.toDouble() ?? 0.0;
    final isCompleted = progress >= 1.0;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomText(
                  topic['topicId'] ?? 'Unknown Topic',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Colors.green.withOpacity(0.1)
                      : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomText(
                  isCompleted ? 'Completed' : '${(progress * 100).toInt()}%',
                  style: TextStyle(
                    color: isCompleted ? Colors.green : Colors.orange,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: isCompleted ? Colors.green : Colors.blue,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}