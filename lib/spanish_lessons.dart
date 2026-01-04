import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'spanish_screen.dart';
import 'spanish_topics_data.dart';
import 'spanish_topics_system.dart';
import 'package:lingua/custom_text.dart';

void main() {
  runApp(SpanishLessons());
}

class SpanishLessons extends StatelessWidget {
  const SpanishLessons({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foreign Language 1 - Spanish',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.light,
        ),
      ),
      home: HomeScreen(),
      routes: {
        '/lesson1': (context) => Lesson1Screen(),
        '/lesson2': (context) => Lesson2Screen(),
        '/lesson3': (context) => Lesson3Screen(),
        '/lesson4': (context) => Lesson4Screen(),
        '/lesson5': (context) => Lesson5Screen(),
        '/lesson6': (context) => Lesson6Screen(),
        '/lesson7': (context) => Lesson7Screen(),
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _fanController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<LessonItem> lessons = [];
  List<FlamencoFan> fans = [];
  final int fanCount = 15;

  double _topicsProgress = 0.0;
  Map<String, double> _lessonProgress = {};
  Map<int, bool> _lessonUnlocked = {};

  @override
  void initState() {
    super.initState();

    _initializeLessons();

    _animationController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    _fanController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    );

    for (int i = 0; i < fanCount; i++) {
      fans.add(FlamencoFan());
    }

    _fanController.addListener(() {
      setState(() {
        for (var fan in fans) {
          fan.update();
        }
      });
    });

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
    _fanController.repeat();

    _updateAllProgress();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAllProgress();
  }

  void _initializeLessons() {
    lessons = [
      LessonItem(
        title: "Introduction to Hispanic Culture",
        subtitle: "Hispanic culture, Spanish language overview",
        route: "/lesson1",
        icon: Icons.public,
        color: Color(0xFF1B5E20), // Dark Green
        progress: 0.0,
        isUnlocked: true,
      ),
      LessonItem(
        title: "Alphabet and Numbers",
        subtitle: "Spanish alphabet, pronunciation, numbers",
        route: "/lesson2",
        icon: Icons.abc,
        color: Color(0xFF1565C0), // Blue
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "Days, Months, and Time",
        subtitle: "Days, months, telling time",
        route: "/lesson3",
        icon: Icons.calendar_today,
        color: Color(0xFF0288D1), // Sky Blue
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "Vocabulary and Grammar",
        subtitle: "Basic vocabulary, grammar structures",
        route: "/lesson4",
        icon: Icons.menu_book,
        color: Color(0xFF7B1FA2), // Purple
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "Basic Phrases",
        subtitle: "Basic phrases, sentence construction",
        route: "/lesson5",
        icon: Icons.chat,
        color: Color(0xFFE91E63), // Pink
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "General Review",
        subtitle: "Comprehensive review and practice",
        route: "/lesson6",
        icon: Icons.quiz,
        color: Color(0xFFD32F2F), // Red
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "Final Project",
        subtitle: "Final project preparation",
        route: "/lesson7",
        icon: Icons.assignment,
        color: Color(0xFFFBC02D), // Yellow
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: "Topics",
        subtitle: "Explore Spanish topics interactively",
        route: "/topics",
        icon: Icons.explore,
        color: Color(0xFFF57C00), // Orange
        progress: 0.0,
        isUnlocked: true,
      ),
    ];
  }

  Future<void> _updateAllProgress() async {
    try {
      print('=== Updating all Spanish progress ===');

      await _updateTopicsProgress();
      await _updateLessonProgress();
      await _checkLessonUnlocks();

      print('=== Finished updating all Spanish progress ===');
    } catch (e, stackTrace) {
      print('Error updating all Spanish progress: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _checkLessonUnlocks() async {
    try {
      print('=== Checking Spanish lesson unlocks ===');

      Map<int, bool> unlockedMap = {};

      unlockedMap[0] = true;

      Map<int, List<String>> lessonTopicIds = {
        0: SpanishTopicsData.getLesson1Topics().map((t) => t.id).toList(),
        1: SpanishTopicsData.getLesson2Topics().map((t) => t.id).toList(),
        2: SpanishTopicsData.getLesson3Topics().map((t) => t.id).toList(),
        3: SpanishTopicsData.getLesson4Topics().map((t) => t.id).toList(),
        4: SpanishTopicsData.getLesson5Topics().map((t) => t.id).toList(),
        5: SpanishTopicsData.getLesson6Topics().map((t) => t.id).toList(),
        6: SpanishTopicsData.getLesson7Topics().map((t) => t.id).toList(),
      };

      for (int i = 1; i < 7; i++) {
        final previousTopicIds = lessonTopicIds[i - 1] ?? [];
        bool allCompleted = true;

        for (final topicId in previousTopicIds) {
          final progress = await SpanishProgressManager.getProgress(topicId);
          if (progress < 1.0) {
            allCompleted = false;
            break;
          }
        }

        unlockedMap[i] = allCompleted;
        print('Spanish Lesson $i unlocked: $allCompleted');
      }

      unlockedMap[7] = true; // Topics always unlocked

      if (mounted) {
        setState(() {
          _lessonUnlocked = unlockedMap;
          _updateLessonsList();
        });
      }

      print('=== Finished checking Spanish lesson unlocks ===');
    } catch (e, stackTrace) {
      print('Error checking Spanish lesson unlocks: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _updateLessonProgress() async {
    try {
      print('=== Starting Spanish _updateLessonProgress ===');

      Map<String, List<TopicContent>> lessonTopicsMap = {
        '/lesson1': SpanishTopicsData.getLesson1Topics(),
        '/lesson2': SpanishTopicsData.getLesson2Topics(),
        '/lesson3': SpanishTopicsData.getLesson3Topics(),
        '/lesson4': SpanishTopicsData.getLesson4Topics(),
        '/lesson5': SpanishTopicsData.getLesson5Topics(),
        '/lesson6': SpanishTopicsData.getLesson6Topics(),
        '/lesson7': SpanishTopicsData.getLesson7Topics(),
      };

      Map<String, double> progressMap = {};

      for (var entry in lessonTopicsMap.entries) {
        final route = entry.key;
        final topics = entry.value;

        if (topics.isEmpty) {
          progressMap[route] = 0.0;
          continue;
        }

        double totalProgress = 0.0;
        for (final topic in topics) {
          final progress = await SpanishProgressManager.getProgress(topic.id);
          totalProgress += progress;
        }

        final averageProgress = totalProgress / topics.length;
        progressMap[route] = averageProgress;

        print(
            'Spanish Lesson $route progress: ${(averageProgress * 100).toInt()}%');
      }

      if (mounted) {
        setState(() {
          _lessonProgress = progressMap;
          _updateLessonsList();
        });
      }

      print('=== Finished Spanish _updateLessonProgress ===');
    } catch (e, stackTrace) {
      print('Error updating Spanish lesson progress: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _updateTopicsProgress() async {
    try {
      print('=== Starting Spanish _updateTopicsProgress ===');

      final topics = SpanishTopicsData.getAllTopics();
      print('Total Spanish topics found: ${topics.length}');

      if (topics.isEmpty) {
        print('No Spanish topics found, setting progress to 0');
        setState(() {
          _topicsProgress = 0.0;
        });
        return;
      }

      double total = 0.0;
      for (final topic in topics) {
        final progress = await SpanishProgressManager.getProgress(topic.id);
        total += progress;
        print(
            'Spanish Topic ${topic.id} (${topic.title}): ${(progress * 100).toInt()}%');
      }

      _topicsProgress = total / topics.length;

      print(
          'Overall Spanish topics progress calculated: ${(_topicsProgress * 100).toInt()}%');
      print('=== Finished Spanish _updateTopicsProgress ===');
    } catch (e, stackTrace) {
      print('Error updating Spanish topics progress: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void _updateLessonsList() {
    lessons = List.from(lessons);
    for (int i = 0; i < lessons.length; i++) {
      final route = lessons[i].route;
      double progress = 0.0;
      bool isUnlocked = true;

      if (route == "/topics") {
        progress = _topicsProgress;
        isUnlocked = true;
      } else if (_lessonProgress.containsKey(route)) {
        progress = _lessonProgress[route]!;
        isUnlocked = _lessonUnlocked[i] ?? (i == 0);
      }

      lessons[i] = LessonItem(
        title: lessons[i].title,
        subtitle: lessons[i].subtitle,
        route: lessons[i].route,
        icon: lessons[i].icon,
        color: lessons[i].color,
        progress: progress,
        isUnlocked: isUnlocked,
      );
    }
  }

  Future<void> _openTopicSelection(BuildContext context) async {
    final topics = SpanishTopicsData.getAllTopics();

    print('Opening Spanish topics modal with ${topics.length} topics');

    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        "Spanish Topics",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () {
                          print('Closing Spanish topics modal');
                          Navigator.pop(context, true);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Expanded(
                    child: SpanishTopicsSelectionScreen(topics: topics),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    print('Modal closed, updating Spanish progress...');
    await _updateAllProgress();
  }

  void _navigateToLesson(
      BuildContext context, LessonItem lesson, int index) async {
    if (!lesson.isUnlocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.lock, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: CustomText(
                    'Complete the previous lesson to unlock this one'),
              ),
            ],
          ),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    if (lesson.route == "/topics") {
      await _openTopicSelection(context);
    } else {
      await Navigator.pushNamed(context, lesson.route);
      await _updateAllProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: FanPainter(fans),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 280.0,
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: Color(0xFF1B5E20),
                foregroundColor: Colors.white,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SpanishScreen(),
                        settings: const RouteSettings(
                            arguments: {'selectedLanguage': 'Spanish'}),
                      ),
                    );
                  },
                ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.refresh, color: Colors.white),
                    onPressed: () async {
                      print('Manual Spanish refresh triggered');
                      await SpanishProgressManager.debugSharedPreferences();
                      await _updateAllProgress();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText('Progress refreshed!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1B5E20),
                          Color(0xFF2E7D32),
                          Color(0xFF388E3C),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -50,
                          top: -50,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        Positioned(
                          left: -30,
                          bottom: -30,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Icon(
                                        Icons.translate,
                                        color: Colors.white,
                                        size: 32,
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            'Foreign Language 1',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          CustomText(
                                            'Spanish',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 24),
                                Container(
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        'City College of Tagaytay',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      CustomText(
                                        'School of Hospitality and Tourism Management',
                                        style: TextStyle(
                                          color: Colors.white60,
                                          fontSize: 13,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      CustomText(
                                        'Learn Spanish for Hospitality Excellence',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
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
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.school,
                                color: Colors.grey[700],
                                size: 28,
                              ),
                              SizedBox(width: 12),
                              CustomText(
                                'Course Lessons',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          CustomText(
                            'Master Spanish through structured lessons',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 24),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              double screenWidth = constraints.maxWidth;
                              int crossAxisCount;
                              double childAspectRatio;

                              if (screenWidth < 600) {
                                crossAxisCount = 1;
                                childAspectRatio = 1.2;
                              } else if (screenWidth < 900) {
                                crossAxisCount = 2;
                                childAspectRatio = 0.9;
                              } else {
                                crossAxisCount = 3;
                                childAspectRatio = 0.85;
                              }

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  crossAxisSpacing: screenWidth < 600 ? 12 : 16,
                                  mainAxisSpacing: screenWidth < 600 ? 12 : 16,
                                  childAspectRatio: childAspectRatio,
                                ),
                                itemCount: lessons.length,
                                itemBuilder: (context, index) {
                                  return AnimatedBuilder(
                                    animation: _animationController,
                                    builder: (context, child) {
                                      return Transform.scale(
                                        scale: _fadeAnimation.value,
                                        child: LessonCard(
                                          lesson: lessons[index],
                                          index: index,
                                          onTap: () async {
                                            _navigateToLesson(
                                                context, lessons[index], index);
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _fanController.dispose();
    super.dispose();
  }
}

// Flamenco Fan class
class FlamencoFan {
  double x;
  double y;
  double vy;
  double rotation;
  double rotationSpeed;
  double openAmount;
  double size;
  Color color;
  double opacity;

  FlamencoFan()
      : x = math.Random().nextDouble() * 400,
        y = 800 + math.Random().nextDouble() * 200,
        vy = -(math.Random().nextDouble() * 0.6 + 0.2),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = math.Random().nextDouble() * 0.03 + 0.01,
        openAmount = math.Random().nextDouble() * math.pi / 3 + math.pi / 6,
        size = math.Random().nextDouble() * 25 + 35,
        opacity = math.Random().nextDouble() * 0.4 + 0.3,
        color = _getRandomFanColor();

  static Color _getRandomFanColor() {
    List<Color> colors = [
      Color(0xFF1B5E20), // Dark Green
      Color(0xFF2E7D32), // Medium Green
      Color(0xFF388E3C), // Green
      Color(0xFF1565C0), // Blue
      Color(0xFF0288D1), // Sky Blue
      Color(0xFF7B1FA2), // Purple
      Color(0xFFE91E63), // Pink
      Color(0xFFD32F2F), // Red
      Color(0xFFFBC02D), // Yellow
      Color(0xFFF9A825), // Amber Yellow
      Color(0xFFF57C00), // Orange
      Color(0xFFFF6F00), // Deep Orange
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    rotation += rotationSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.6 + 0.2);
    }
  }
}

// Fan Painter
class FanPainter extends CustomPainter {
  final List<FlamencoFan> fans;

  FanPainter(this.fans);

  @override
  void paint(Canvas canvas, Size size) {
    for (var fan in fans) {
      _drawFan(canvas, fan);
    }
  }

  void _drawFan(Canvas canvas, FlamencoFan fan) {
    canvas.save();
    canvas.translate(fan.x, fan.y);
    canvas.rotate(fan.rotation);

    Paint ribPaint = Paint()
      ..color = Colors.black.withOpacity(fan.opacity * 0.6)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    int ribCount = 12;
    double angleStep = fan.openAmount / ribCount;
    double startAngle = -fan.openAmount / 2;

    for (int i = 0; i <= ribCount; i++) {
      double angle = startAngle + angleStep * i;
      double endX = math.cos(angle) * fan.size;
      double endY = math.sin(angle) * fan.size;
      canvas.drawLine(Offset.zero, Offset(endX, endY), ribPaint);
    }

    Paint fabricPaint = Paint()
      ..color = fan.color.withOpacity(fan.opacity)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < ribCount; i++) {
      double angle1 = startAngle + angleStep * i;
      double angle2 = startAngle + angleStep * (i + 1);

      Path sectionPath = Path();
      sectionPath.moveTo(0, 0);
      sectionPath.lineTo(
          math.cos(angle1) * fan.size, math.sin(angle1) * fan.size);

      for (double t = 0; t <= 1; t += 0.1) {
        double angle = angle1 + (angle2 - angle1) * t;
        sectionPath.lineTo(
            math.cos(angle) * fan.size, math.sin(angle) * fan.size);
      }

      sectionPath.close();

      if (i % 2 == 0) {
        canvas.drawPath(sectionPath, fabricPaint);
      }
    }

    Paint lacePaint = Paint()
      ..color = Color(0xFFFFC107).withOpacity(fan.opacity * 0.7)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    double laceRadius = fan.size * 0.7;
    Path lacePath = Path();
    for (int i = 0; i <= ribCount * 2; i++) {
      double angle = startAngle + (fan.openAmount / (ribCount * 2)) * i;
      double x = math.cos(angle) * laceRadius;
      double y = math.sin(angle) * laceRadius;
      if (i == 0) {
        lacePath.moveTo(x, y);
      } else {
        lacePath.lineTo(x, y);
      }
    }
    canvas.drawPath(lacePath, lacePaint);

    Paint handlePaint = Paint()
      ..color = Colors.black.withOpacity(fan.opacity * 0.8)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset.zero,
      Offset(0, fan.size * 0.3),
      handlePaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LessonItem {
  final String title;
  final String subtitle;
  final String route;
  final IconData icon;
  final Color color;
  final double progress;
  final bool isUnlocked;

  LessonItem({
    required this.title,
    required this.subtitle,
    required this.route,
    required this.icon,
    required this.color,
    required this.progress,
    this.isUnlocked = false,
  });
}

// LessonCard Widget
class LessonCard extends StatefulWidget {
  final LessonItem lesson;
  final int index;
  final VoidCallback? onTap;

  const LessonCard(
      {super.key, required this.lesson, required this.index, this.onTap});

  @override
  _LessonCardState createState() => _LessonCardState();
}

class _LessonCardState extends State<LessonCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      bool isSmallCard = constraints.maxWidth < 300;
      double iconSize = isSmallCard ? 48 : 56;
      double titleFontSize = isSmallCard ? 16 : 18;
      double subtitleFontSize = isSmallCard ? 12 : 13;
      double padding = isSmallCard ? 16 : 20;

      return Opacity(
        opacity: widget.lesson.isUnlocked ? 1.0 : 0.6,
        child: GestureDetector(
          onTapDown: (_) =>
              widget.lesson.isUnlocked ? _hoverController.forward() : null,
          onTapUp: (_) =>
              widget.lesson.isUnlocked ? _hoverController.reverse() : null,
          onTapCancel: () =>
              widget.lesson.isUnlocked ? _hoverController.reverse() : null,
          onTap: widget.onTap,
          child: AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: widget.lesson.isUnlocked ? _scaleAnimation.value : 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: widget.lesson.isUnlocked
                          ? [
                              widget.lesson.color.withOpacity(0.08),
                              widget.lesson.color.withOpacity(0.03),
                            ]
                          : [
                              Colors.grey[300]!,
                              Colors.grey[200]!,
                            ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: widget.lesson.isUnlocked
                            ? widget.lesson.color.withOpacity(0.15)
                            : Colors.grey.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        spreadRadius: 0,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: widget.lesson.isUnlocked
                          ? widget.lesson.color.withOpacity(0.2)
                          : Colors.grey[400]!,
                      width: widget.lesson.isUnlocked ? 1.5 : 2,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(padding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: iconSize,
                                  height: iconSize,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: widget.lesson.isUnlocked
                                          ? [
                                              widget.lesson.color
                                                  .withOpacity(0.8),
                                              widget.lesson.color,
                                            ]
                                          : [
                                              Colors.grey[400]!,
                                              Colors.grey[500]!,
                                            ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: widget.lesson.isUnlocked
                                            ? widget.lesson.color
                                                .withOpacity(0.3)
                                            : Colors.transparent,
                                        spreadRadius: 0,
                                        blurRadius: 12,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    widget.lesson.isUnlocked
                                        ? widget.lesson.icon
                                        : Icons.lock,
                                    color: Colors.white,
                                    size: isSmallCard ? 24 : 28,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: isSmallCard ? 8 : 12,
                                      vertical: isSmallCard ? 4 : 6),
                                  decoration: BoxDecoration(
                                    color: widget.lesson.isUnlocked
                                        ? widget.lesson.color.withOpacity(0.1)
                                        : Colors.grey[400],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: CustomText(
                                    widget.lesson.isUnlocked
                                        ? '${widget.index + 1}'
                                        : '🔒',
                                    style: TextStyle(
                                      color: widget.lesson.isUnlocked
                                          ? widget.lesson.color
                                          : Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: isSmallCard ? 12 : 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: isSmallCard ? 12 : 16),
                            Flexible(
                              child: CustomText(
                                widget.lesson.title,
                                style: TextStyle(
                                  fontSize: titleFontSize,
                                  fontWeight: FontWeight.bold,
                                  color: widget.lesson.isUnlocked
                                      ? Colors.grey[800]
                                      : Colors.grey[600],
                                  height: 1.2,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(height: isSmallCard ? 6 : 8),
                            Flexible(
                              child: CustomText(
                                widget.lesson.subtitle,
                                style: TextStyle(
                                  fontSize: subtitleFontSize,
                                  color: widget.lesson.isUnlocked
                                      ? Colors.grey[600]
                                      : Colors.grey[500],
                                  height: 1.4,
                                ),
                                maxLines: isSmallCard ? 2 : 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Spacer(),
                            if (widget.lesson.isUnlocked) ...[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        'Progress',
                                        style: TextStyle(
                                          fontSize: isSmallCard ? 11 : 12,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      CustomText(
                                        '${(widget.lesson.progress * 100).toInt()}%',
                                        style: TextStyle(
                                          fontSize: isSmallCard ? 11 : 12,
                                          color: widget.lesson.color,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: widget.lesson.progress,
                                      backgroundColor: Colors.grey[200],
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        widget.lesson.color,
                                      ),
                                      minHeight: isSmallCard ? 4 : 6,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: isSmallCard ? 10 : 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: CustomText(
                                      'Start Learning',
                                      style: TextStyle(
                                        fontSize: isSmallCard ? 13 : 14,
                                        color: widget.lesson.color,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Container(
                                    width: isSmallCard ? 28 : 32,
                                    height: isSmallCard ? 28 : 32,
                                    decoration: BoxDecoration(
                                      color:
                                          widget.lesson.color.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      Icons.arrow_forward_ios,
                                      size: isSmallCard ? 14 : 16,
                                      color: widget.lesson.color,
                                    ),
                                  ),
                                ],
                              ),
                            ] else ...[
                              Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    size: 14,
                                    color: Colors.grey[600],
                                  ),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: CustomText(
                                      'Complete previous lesson',
                                      style: TextStyle(
                                        fontSize: 11,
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
                      if (!widget.lesson.isUnlocked)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }
}

// Base Lesson Screen Template
class LessonScreen extends StatefulWidget {
  final String title;
  final List<TopicItem> topics;
  final Color color;

  const LessonScreen({
    super.key,
    required this.title,
    required this.topics,
    required this.color,
  });

  @override
  _LessonScreenState createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _fanController;
  late Animation<double> _fadeAnimation;
  List<FlamencoFan> fans = [];
  final int fanCount = 15;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _fanController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    );

    for (int i = 0; i < fanCount; i++) {
      fans.add(FlamencoFan());
    }

    _fanController.addListener(() {
      setState(() {
        for (var fan in fans) {
          fan.update();
        }
      });
    });

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _animationController.forward();
    _fanController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _fanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: FanPainter(fans),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200.0,
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: widget.color,
                foregroundColor: Colors.white,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  title: CustomText(
                    widget.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.color,
                          widget.color.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -50,
                          top: -30,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          'Temas',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 8),
                        CustomText(
                          'Selecciona un tema para comenzar a aprender',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 6),
                        child: TopicCard(
                          topic: widget.topics[index],
                          color: widget.color,
                          index: index,
                        ),
                      ),
                    );
                  },
                  childCount: widget.topics.length,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TopicItem {
  final String title;
  final String description;
  final IconData icon;

  TopicItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class TopicCard extends StatefulWidget {
  final TopicItem topic;
  final Color color;
  final int index;

  const TopicCard(
      {super.key,
      required this.topic,
      required this.color,
      required this.index});

  @override
  _TopicCardState createState() => _TopicCardState();
}

class _TopicCardState extends State<TopicCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<TopicContent> lessonTopicContents = [];
    if (widget.color == Color(0xFF1B5E20)) {
      lessonTopicContents = SpanishTopicsData.getLesson1Topics();
    } else if (widget.color == Color(0xFF1565C0)) {
      lessonTopicContents = SpanishTopicsData.getLesson2Topics();
    } else if (widget.color == Color(0xFF0288D1)) {
      lessonTopicContents = SpanishTopicsData.getLesson3Topics();
    } else if (widget.color == Color(0xFF7B1FA2)) {
      lessonTopicContents = SpanishTopicsData.getLesson4Topics();
    } else if (widget.color == Color(0xFFE91E63)) {
      lessonTopicContents = SpanishTopicsData.getLesson5Topics();
    } else if (widget.color == Color(0xFFD32F2F)) {
      lessonTopicContents = SpanishTopicsData.getLesson6Topics();
    } else if (widget.color == Color(0xFFFBC02D)) {
      lessonTopicContents = SpanishTopicsData.getLesson7Topics();
    }

    TopicContent? topicContent;
    if (widget.index < lessonTopicContents.length) {
      topicContent = lessonTopicContents[widget.index];
    }

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: () async {
        if (topicContent != null) {
          final topicWithColor = TopicContent(
            id: topicContent.id,
            title: topicContent.title,
            description: topicContent.description,
            color: widget.color,
            icon: topicContent.icon,
            sections: topicContent.sections,
          );

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SpanishTopicContentScreen(topic: topicWithColor),
            ),
          );
        }
      },
      child: FutureBuilder<double>(
        future: topicContent != null
            ? SpanishProgressManager.getProgress(topicContent.id)
            : Future.value(0.0),
        builder: (context, snapshot) {
          final progress = snapshot.data ?? 0.0;

          return AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        widget.color.withOpacity(0.08),
                        widget.color.withOpacity(0.03),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: widget.color.withOpacity(0.15),
                        spreadRadius: 0,
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        spreadRadius: 0,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: widget.color.withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                widget.color.withOpacity(0.8),
                                widget.color,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: widget.color.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.topic.icon,
                            color: Colors.white,
                            size: 28,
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
                                      widget.topic.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: widget.color.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: CustomText(
                                      '${widget.index + 1}',
                                      style: TextStyle(
                                        color: widget.color,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6),
                              CustomText(
                                widget.topic.description,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 15,
                                  height: 1.4,
                                ),
                              ),
                              if (progress > 0.0) ...[
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: LinearProgressIndicator(
                                          value: progress,
                                          backgroundColor: Colors.grey[200],
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            widget.color,
                                          ),
                                          minHeight: 4,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    CustomText(
                                      '${(progress * 100).toInt()}%',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: widget.color,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: 16),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: widget.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.play_arrow,
                            color: widget.color,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Individual Lesson Screens
class Lesson1Screen extends StatelessWidget {
  const Lesson1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson1Topics();
    return LessonScreen(
      title: "Introduction to Hispanic Culture",
      color: Color(0xFF1B5E20), // Dark Green - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson2Screen extends StatelessWidget {
  const Lesson2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson2Topics();
    return LessonScreen(
      title: "Alphabet and Numbers",
      color: Color(0xFF1565C0), // Blue - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson3Screen extends StatelessWidget {
  const Lesson3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson3Topics();
    return LessonScreen(
      title: "Days, Months, and Time",
      color: Color(0xFF0288D1), // Sky Blue - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson4Screen extends StatelessWidget {
  const Lesson4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson4Topics();
    return LessonScreen(
      title: "Vocabulary and Grammar",
      color: Color(0xFF7B1FA2), // Purple - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson5Screen extends StatelessWidget {
  const Lesson5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson5Topics();
    return LessonScreen(
      title: "Basic Phrases",
      color: Color(0xFFE91E63), // Pink - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson6Screen extends StatelessWidget {
  const Lesson6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson6Topics();
    return LessonScreen(
      title: "General Review",
      color: Color(0xFFD32F2F), // Red - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}

class Lesson7Screen extends StatelessWidget {
  const Lesson7Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = SpanishTopicsData.getLesson7Topics();
    return LessonScreen(
      title: "Final Project",
      color: Color(0xFFFBC02D), // Yellow - matches lesson card
      topics: lessonTopics
          .map((t) => TopicItem(
                title: t.title,
                description: t.description,
                icon: t.icon,
              ))
          .toList(),
    );
  }
}
