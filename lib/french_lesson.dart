import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'french_screen.dart';
import 'french_topics_data.dart';
import 'french_topics_system.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

void main() {
  runApp(FrenchLessons());
}

class FrenchLessons extends StatelessWidget {
  const FrenchLessons({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'French Lessons',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0055A4),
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
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  late AnimationController _animationController;
  late AnimationController _eiffelController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<LessonItem> lessons = [];
  List<EiffelTower> eiffelTowers = [];
  final int towerCount = 25;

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

    _eiffelController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    );

    for (int i = 0; i < towerCount; i++) {
      eiffelTowers.add(EiffelTower());
    }

    _eiffelController.addListener(() {
      setState(() {
        for (var tower in eiffelTowers) {
          tower.update();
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
    _eiffelController.repeat();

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
        title: 'Course Introduction',
        subtitle: 'Introduction au cours',
        route: '/lesson1',
        icon: Icons.school,
        color: Color(0xFF0055A4),
        progress: 0.0,
        isUnlocked: true,
      ),
      LessonItem(
        title: 'Culture, Alphabet & Numbers',
        subtitle: 'Culture, Alphabet et Nombres',
        route: '/lesson2',
        icon: Icons.abc,
        color: Colors.blue,
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: 'Days & Months',
        subtitle: 'Jours et Mois',
        route: '/lesson3',
        icon: Icons.calendar_view_week,
        color: Colors.green,
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: 'Telling Time',
        subtitle: 'L\'heure',
        route: '/lesson4',
        icon: Icons.access_time,
        color: Colors.indigo,
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: 'Colors & Shapes',
        subtitle: 'Couleurs et Formes',
        route: '/lesson5',
        icon: Icons.palette,
        color: Colors.pink,
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: 'Essential French',
        subtitle: 'Français Essentiel',
        route: '/lesson6',
        icon: Icons.stars,
        color: Colors.deepOrange,
        progress: 0.0,
        isUnlocked: false,
      ),
      LessonItem(
        title: 'All Topics',
        subtitle: 'Explore all French topics',
        route: '/topics',
        icon: Icons.menu_book,
        color: Color(0xFF0055A4),
        progress: 0.0,
        isUnlocked: true,
      ),
    ];
  }

  Future<void> _updateAllProgress() async {
    try {
      print('=== Updating all French progress ===');

      await _updateTopicsProgress();
      await _updateLessonProgress();
      await _checkLessonUnlocks();

      print('=== Finished updating all French progress ===');
    } catch (e, stackTrace) {
      print('Error updating all French progress: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _checkLessonUnlocks() async {
    try {
      print('=== Checking French lesson unlocks ===');

      Map<int, bool> unlockedMap = {};

      // Lesson 0 (index 0) is always unlocked
      unlockedMap[0] = true;

      // Map routes to lesson indices and their topic IDs
      Map<int, List<String>> lessonTopicIds = {
        0: FrenchTopicsData.getLesson1Topics().map((t) => t.id).toList(),
        1: FrenchTopicsData.getLesson2Topics().map((t) => t.id).toList(),
        2: FrenchTopicsData.getLesson3Topics().map((t) => t.id).toList(),
        3: FrenchTopicsData.getLesson4Topics().map((t) => t.id).toList(),
        4: FrenchTopicsData.getLesson5Topics().map((t) => t.id).toList(),
        5: FrenchTopicsData.getLesson6Topics().map((t) => t.id).toList(),
      };

      // Check each lesson
      for (int i = 1; i < 6; i++) {
        // Check if previous lesson is completed
        final previousTopicIds = lessonTopicIds[i - 1] ?? [];
        bool allCompleted = true;

        for (final topicId in previousTopicIds) {
          final progress = await ProgressManager.getProgress(topicId);
          if (progress < 1.0) {
            allCompleted = false;
            break;
          }
        }

        unlockedMap[i] = allCompleted;
        print('Lesson $i unlocked: $allCompleted');
      }

      // Topics (index 6) is always unlocked
      unlockedMap[6] = true;

      if (mounted) {
        setState(() {
          _lessonUnlocked = unlockedMap;
          _updateLessonsList();
        });
      }

      print('=== Finished checking French lesson unlocks ===');
    } catch (e, stackTrace) {
      print('Error checking French lesson unlocks: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _updateLessonProgress() async {
    try {
      print('=== Starting _updateLessonProgress ===');

      Map<String, List<TopicContent>> lessonTopicsMap = {
        '/lesson1': FrenchTopicsData.getLesson1Topics(),
        '/lesson2': FrenchTopicsData.getLesson2Topics(),
        '/lesson3': FrenchTopicsData.getLesson3Topics(),
        '/lesson4': FrenchTopicsData.getLesson4Topics(),
        '/lesson5': FrenchTopicsData.getLesson5Topics(),
        '/lesson6': FrenchTopicsData.getLesson6Topics(),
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
          final progress = await ProgressManager.getProgress(topic.id);
          totalProgress += progress;
        }

        final averageProgress = totalProgress / topics.length;
        progressMap[route] = averageProgress;

        print('Lesson $route progress: ${(averageProgress * 100).toInt()}%');
      }

      if (mounted) {
        setState(() {
          _lessonProgress = progressMap;
          _updateLessonsList();
        });
      }

      print('=== Finished _updateLessonProgress ===');
    } catch (e, stackTrace) {
      print('Error updating lesson progress: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _updateTopicsProgress() async {
    try {
      print('=== Starting _updateTopicsProgress ===');

      final topics = FrenchTopicsData.getAllTopics();
      print('Total French topics found: ${topics.length}');

      if (topics.isEmpty) {
        print('No topics found, setting progress to 0');
        setState(() {
          _topicsProgress = 0.0;
        });
        return;
      }

      double total = 0.0;
      for (final topic in topics) {
        final progress = await ProgressManager.getProgress(topic.id);
        total += progress;
        print(
            'Topic ${topic.id} (${topic.title}): ${(progress * 100).toInt()}%');
      }

      _topicsProgress = total / topics.length;

      print(
          'Overall topics progress calculated: ${(_topicsProgress * 100).toInt()}%');
      print('=== Finished _updateTopicsProgress ===');
    } catch (e, stackTrace) {
      print('Error updating topics progress: $e');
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
        isUnlocked = true; // Topics always unlocked
      } else if (_lessonProgress.containsKey(route)) {
        progress = _lessonProgress[route]!;
        isUnlocked =
            _lessonUnlocked[i] ?? (i == 0); // First lesson always unlocked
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
    final topics = FrenchTopicsData.getAllTopics();
    final allTopicsColor = Color(0xFF0055A4);

    print('Opening French topics modal with ${topics.length} topics');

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
                        "French Topics",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () {
                          print('Closing topics modal');
                          Navigator.pop(context, true);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Expanded(
                    child: TopicsSelectionScreen(topics: topics),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    print('Modal closed, updating progress...');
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
    return buildWithExitConfirmation(
      Scaffold(
        backgroundColor: Color(0xFFF8FAFC),
        body: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: EiffelTowerPainter(eiffelTowers),
              ),
            ),
            CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280.0,
                  floating: false,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: Color(0xFF0055A4),
                  foregroundColor: Colors.white,
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FrenchScreen(),
                        ),
                      );
                    },
                  ),
                  actions: [
                    IconButton(
                      icon: Icon(Icons.refresh, color: Colors.white),
                      onPressed: () async {
                        print('Manual refresh triggered');
                        await ProgressManager.debugSharedPreferences();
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
                            Color(0xFF001F54),
                            Color(0xFF0055A4),
                            Color(0xFF2B7FDB),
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
                                          borderRadius:
                                              BorderRadius.circular(16),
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
                                              'Cours de Français',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            CustomText(
                                              'French Lessons',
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
                                          'LINGUAA LEARN',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        CustomText(
                                          'Master French through structured lessons',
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
                              'Master French through structured lessons',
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
                                    crossAxisSpacing:
                                        screenWidth < 600 ? 12 : 16,
                                    mainAxisSpacing:
                                        screenWidth < 600 ? 12 : 16,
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
                                              _navigateToLesson(context,
                                                  lessons[index], index);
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
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _eiffelController.dispose();
    super.dispose();
  }
}

// Eiffel Tower class for animation
class EiffelTower {
  double x;
  double y;
  double vy;
  double swing;
  double swingSpeed;
  double swingAmount;
  double size;
  Color color;
  double opacity;
  double rotation;

  EiffelTower()
      : x = math.Random().nextDouble() * 400,
        y = 800 + math.Random().nextDouble() * 200,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        swing = math.Random().nextDouble() * 2 * math.pi,
        swingSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        swingAmount = math.Random().nextDouble() * 15 + 10,
        size = math.Random().nextDouble() * 30 + 40,
        opacity = math.Random().nextDouble() * 0.5 + 0.3,
        rotation = math.Random().nextDouble() * 0.3 - 0.15,
        color = _getRandomTowerColor();

  static Color _getRandomTowerColor() {
    List<Color> colors = [
      Color(0xFFFFFFFF),
      Color(0xFFE8F4FF),
      Color(0xFF87CEEB),
      Color(0xFF5B9BD5),
      Color(0xFFB0C4DE),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    swing += swingSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.8 + 0.3);
    }
  }

  double getSwingX() {
    return x + math.sin(swing) * swingAmount;
  }
}

// Custom painter for Eiffel Towers
class EiffelTowerPainter extends CustomPainter {
  final List<EiffelTower> towers;

  EiffelTowerPainter(this.towers);

  @override
  void paint(Canvas canvas, Size size) {
    for (var tower in towers) {
      _drawEiffelTower(canvas, tower);
    }
  }

  void _drawEiffelTower(Canvas canvas, EiffelTower tower) {
    canvas.save();

    double displayX = tower.getSwingX();
    canvas.translate(displayX, tower.y);
    canvas.rotate(tower.rotation);

    Paint towerPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity)
      ..style = PaintingStyle.fill;

    Paint strokePaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    Paint thinStrokePaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    Path leftLeg1 = Path();
    leftLeg1.moveTo(-tower.size * 0.4, tower.size * 0.5);
    leftLeg1.lineTo(-tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(leftLeg1, strokePaint);

    Path leftLeg2 = Path();
    leftLeg2.moveTo(-tower.size * 0.3, tower.size * 0.5);
    leftLeg2.lineTo(-tower.size * 0.18, tower.size * 0.15);
    canvas.drawPath(leftLeg2, strokePaint);

    Path rightLeg1 = Path();
    rightLeg1.moveTo(tower.size * 0.3, tower.size * 0.5);
    rightLeg1.lineTo(tower.size * 0.18, tower.size * 0.15);
    canvas.drawPath(rightLeg1, strokePaint);

    Path rightLeg2 = Path();
    rightLeg2.moveTo(tower.size * 0.4, tower.size * 0.5);
    rightLeg2.lineTo(tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(rightLeg2, strokePaint);

    Path arch = Path();
    arch.moveTo(-tower.size * 0.22, tower.size * 0.15);
    arch.quadraticBezierTo(
        0, tower.size * 0.25, tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(arch, strokePaint);

    canvas.drawLine(
      Offset(-tower.size * 0.22, tower.size * 0.15),
      Offset(tower.size * 0.22, tower.size * 0.15),
      strokePaint,
    );

    for (double i = 0.15; i < 0.45; i += 0.08) {
      canvas.drawLine(
        Offset(-tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        Offset(tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        thinStrokePaint,
      );
    }

    Path leftMiddle = Path();
    leftMiddle.moveTo(-tower.size * 0.22, tower.size * 0.15);
    leftMiddle.lineTo(-tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(leftMiddle, strokePaint);

    Path rightMiddle = Path();
    rightMiddle.moveTo(tower.size * 0.22, tower.size * 0.15);
    rightMiddle.lineTo(tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(rightMiddle, strokePaint);

    canvas.drawLine(
      Offset(-tower.size * 0.12, -tower.size * 0.05),
      Offset(tower.size * 0.12, -tower.size * 0.05),
      strokePaint,
    );

    for (double i = -0.05; i > -0.15; i -= 0.06) {
      double width = 0.12 - ((-0.05 - i) * 0.4);
      canvas.drawLine(
        Offset(-tower.size * width, tower.size * i),
        Offset(tower.size * width, tower.size * i),
        thinStrokePaint,
      );
    }

    Path leftTop = Path();
    leftTop.moveTo(-tower.size * 0.12, -tower.size * 0.05);
    leftTop.lineTo(-tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(leftTop, strokePaint);

    Path rightTop = Path();
    rightTop.moveTo(tower.size * 0.12, -tower.size * 0.05);
    rightTop.lineTo(tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(rightTop, strokePaint);

    canvas.drawLine(
      Offset(-tower.size * 0.05, -tower.size * 0.28),
      Offset(tower.size * 0.05, -tower.size * 0.28),
      strokePaint,
    );

    Path deck = Path();
    deck.moveTo(-tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.04, -tower.size * 0.32);
    deck.lineTo(-tower.size * 0.04, -tower.size * 0.32);
    deck.close();
    canvas.drawPath(deck, towerPaint);
    canvas.drawPath(deck, strokePaint);

    Path spire = Path();
    spire.moveTo(0, -tower.size * 0.32);
    spire.lineTo(tower.size * 0.02, -tower.size * 0.38);
    spire.lineTo(-tower.size * 0.02, -tower.size * 0.38);
    spire.close();
    canvas.drawPath(spire, towerPaint);

    Paint antennaPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawLine(
      Offset(0, -tower.size * 0.38),
      Offset(0, -tower.size * 0.52),
      antennaPaint,
    );

    for (int i = 0; i < 3; i++) {
      double yPos = tower.size * (0.35 - i * 0.08);
      double width = 0.35 - i * 0.05;
      canvas.drawLine(
        Offset(-tower.size * width, yPos),
        Offset(tower.size * width, yPos),
        thinStrokePaint,
      );
    }

    Paint glowPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.15)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, tower.size * 0.5);

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset.zero,
        width: tower.size * 1.0,
        height: tower.size * 1.3,
      ),
      glowPaint,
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

// LessonCard Widget with Lock/Unlock UI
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

// Base Lesson Screen Template with Eiffel Tower Animation
class LessonScreen extends StatefulWidget {
  final String title;
  final List<TopicContent> topics;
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
  late AnimationController _eiffelController;
  late Animation<double> _fadeAnimation;
  List<EiffelTower> eiffelTowers = [];
  final int towerCount = 20;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _eiffelController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    );

    for (int i = 0; i < towerCount; i++) {
      eiffelTowers.add(EiffelTower());
    }

    _eiffelController.addListener(() {
      setState(() {
        for (var tower in eiffelTowers) {
          tower.update();
        }
      });
    });

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _animationController.forward();
    _eiffelController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _eiffelController.dispose();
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
              painter: EiffelTowerPainter(eiffelTowers),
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
                          'Topics',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 8),
                        CustomText(
                          'Select a topic to begin learning',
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
                        child: TopicCardFromContent(
                          topic: widget.topics[index],
                          color: widget.color,
                          index: index,
                          onReturn: () {},
                        ),
                      ),
                    );
                  },
                  childCount: widget.topics.length,
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Widget that works with TopicContent directly
class TopicCardFromContent extends StatefulWidget {
  final TopicContent topic;
  final Color color;
  final int index;
  final VoidCallback? onReturn;

  const TopicCardFromContent({
    super.key,
    required this.topic,
    required this.color,
    required this.index,
    this.onReturn,
  });

  @override
  _TopicCardFromContentState createState() => _TopicCardFromContentState();
}

class _TopicCardFromContentState extends State<TopicCardFromContent>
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
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: () async {
        final topicWithColor = TopicContent(
          id: widget.topic.id,
          title: widget.topic.title,
          description: widget.topic.description,
          color: widget.color,
          icon: widget.topic.icon,
          sections: widget.topic.sections,
        );

        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TopicContentScreen(topic: topicWithColor),
          ),
        );
        if (result == true) {
          print('Returned from topic content screen');
          widget.onReturn?.call();
        }
      },
      child: AnimatedBuilder(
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
      ),
    );
  }
}

// Individual Lesson Screens
class Lesson1Screen extends StatelessWidget {
  const Lesson1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson1Topics();
    return LessonScreen(
      title: "Course Introduction",
      color: Color(0xFF0055A4),
      topics: lessonTopics,
    );
  }
}

class Lesson2Screen extends StatelessWidget {
  const Lesson2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson2Topics();
    return LessonScreen(
      title: "Culture, Alphabet & Numbers",
      color: Colors.blue,
      topics: lessonTopics,
    );
  }
}

class Lesson3Screen extends StatelessWidget {
  const Lesson3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson3Topics();
    return LessonScreen(
      title: "Days & Months",
      color: Colors.green,
      topics: lessonTopics,
    );
  }
}

class Lesson4Screen extends StatelessWidget {
  const Lesson4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson4Topics();
    return LessonScreen(
      title: "Telling Time",
      color: Colors.indigo,
      topics: lessonTopics,
    );
  }
}

class Lesson5Screen extends StatelessWidget {
  const Lesson5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson5Topics();
    return LessonScreen(
      title: "Colors & Shapes",
      color: Colors.pink,
      topics: lessonTopics,
    );
  }
}

class Lesson6Screen extends StatelessWidget {
  const Lesson6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessonTopics = FrenchTopicsData.getLesson6Topics();
    return LessonScreen(
      title: "Essential French",
      color: Colors.deepOrange,
      topics: lessonTopics,
    );
  }
}