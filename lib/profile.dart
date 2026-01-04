import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';
import 'about_us.dart';
import 'assessment_screen.dart';
import 'settings.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'japan_assessment.dart';
import 'mandarin_assessment.dart';
import 'french_assessment.dart';
import 'spanish_assessment.dart';
import 'exit_confirmation_dialog.dart';
import 'streak_manager.dart';
import 'package:lingua/custom_text.dart';

// Advanced particle with trails
class AdvancedParticle {
  double x;
  double y;
  double vx;
  double vy;
  double size;
  Color color;
  double opacity;
  double rotation;
  double rotationSpeed;
  List<Offset> trail = [];
  int maxTrailLength = 8;

  AdvancedParticle()
      : x = math.Random().nextDouble() * 400,
        y = math.Random().nextDouble() * 800,
        vx = (math.Random().nextDouble() - 0.5) * 0.8,
        vy = -math.Random().nextDouble() * 1.2 - 0.5,
        size = math.Random().nextDouble() * 5 + 2,
        opacity = math.Random().nextDouble() * 0.6 + 0.4,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.02,
        color = _getRandomColor();

  static Color _getRandomColor() {
    List<Color> colors = [
      const Color(0xFFFF9800),
      const Color.fromARGB(255, 193, 123, 18),
      const Color(0xFFFF6F00),
      const Color(0xFFFFA726),
      const Color(0xFFFFFFFF),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    trail.insert(0, Offset(x, y));
    if (trail.length > maxTrailLength) {
      trail.removeLast();
    }

    x += vx;
    y += vy;
    rotation += rotationSpeed;

    x += math.sin(y * 0.02) * 0.5;
    vx += math.sin(y * 0.01) * 0.02;

    if (y < -20) {
      y = 820;
      x = math.Random().nextDouble() * 400;
      trail.clear();
    }

    if (x > 420) {
      x = -20;
    } else if (x < -20) {
      x = 420;
    }
  }
}

// Wave animation
class Wave {
  double phase;
  double amplitude;
  double frequency;
  Color color;
  double opacity;

  Wave({
    required this.phase,
    required this.amplitude,
    required this.frequency,
    required this.color,
    required this.opacity,
  });
}

// Ultra enhanced painter
class UltraEnhancedProfilePainter extends CustomPainter {
  final List<AdvancedParticle> particles;
  final double animationValue;
  final List<Wave> waves;

  const UltraEnhancedProfilePainter(
      this.particles, this.animationValue, this.waves);

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color.fromARGB(255, 231, 177, 92),
          const Color.fromARGB(255, 127, 82, 14),
          const Color.fromARGB(255, 157, 99, 13),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    for (var wave in waves) {
      _drawWave(canvas, size, wave, animationValue);
    }

    _drawSoftCircle(canvas, Offset(size.width * 0.15, size.height * 0.2), 80,
        const Color(0xFFFF9800), animationValue);
    _drawSoftCircle(canvas, Offset(size.width * 0.85, size.height * 0.7), 100,
        const Color(0xFFFFB74D), animationValue + 0.5);

    for (var particle in particles) {
      _drawSubtleParticle(canvas, particle);
    }

    _drawShimmer(canvas, size, animationValue);
  }

  void _drawWave(Canvas canvas, Size size, Wave wave, double time) {
    final path = Path();
    final paint = Paint()
      ..color = wave.color.withOpacity(wave.opacity)
      ..style = PaintingStyle.fill;

    path.moveTo(0, size.height);

    for (double i = 0; i <= size.width; i++) {
      double y = size.height * 0.7 +
          math.sin((i / size.width) * wave.frequency * 2 * math.pi +
                  time * 2 * math.pi +
                  wave.phase) *
              wave.amplitude;
      path.lineTo(i, y);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawSoftCircle(Canvas canvas, Offset center, double baseRadius,
      Color color, double time) {
    double pulse = math.sin(time * 2 * math.pi) * 0.15 + 1;
    double radius = baseRadius * pulse;

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.15),
          color.withOpacity(0.08),
          Colors.transparent,
        ],
        stops: const [0.0, 0.6, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.5));
    canvas.drawCircle(center, radius * 1.5, glowPaint);

    final corePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.25),
          color.withOpacity(0.1),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, corePaint);
  }

  void _drawSubtleParticle(Canvas canvas, AdvancedParticle particle) {
    final particlePaint = Paint()
      ..color = particle.color.withOpacity(particle.opacity * 0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    canvas.drawCircle(
        Offset(particle.x, particle.y), particle.size * 0.8, particlePaint);
  }

  void _drawShimmer(Canvas canvas, Size size, double time) {
    final shimmerPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.transparent,
          Colors.white.withOpacity(0.03),
          Colors.transparent,
        ],
        stops: [
          (time % 1.0) - 0.3,
          time % 1.0,
          (time % 1.0) + 0.3,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), shimmerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 0;
  int _selectedTab = 0; // 0 for Achievements, 1 for Badges
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _profileController;
  late AnimationController _particleController;
  late AnimationController _waveController;
  late List<Animation<double>> _letterAnimations;
  final LanguageState _languageState = LanguageState();
  final StreakManager _streakManager = StreakManager();
  List<AdvancedParticle> particles = [];
  List<Wave> waves = [];
  final int particleCount = 60;

  String _userName = 'Name Here';
  String _selectedGender = 'male';

  @override
  void initState() {
    super.initState();

    _loadUserData();
    _initializeStreak();

    for (int i = 0; i < particleCount; i++) {
      particles.add(AdvancedParticle());
    }

    waves = [
      Wave(
          phase: 0,
          amplitude: 20,
          frequency: 2,
          color: const Color(0xFFFF9800),
          opacity: 0.08),
      Wave(
          phase: 1,
          amplitude: 15,
          frequency: 3,
          color: const Color(0xFFFFB74D),
          opacity: 0.06),
    ];

    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _profileController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _particleController = AnimationController(
      duration: const Duration(seconds: 40),
      vsync: this,
    );

    _waveController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );

    _particleController.addListener(() {
      setState(() {
        for (var particle in particles) {
          particle.update();
        }
      });
    });

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
    _profileController.forward();
    _particleController.repeat();
    _waveController.repeat();

    _languageState.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? 'John Doe';
      _selectedGender = prefs.getString('user_gender') ?? 'male';
    });
  }

  Future<void> _initializeStreak() async {
    await _streakManager.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  List<int> _getEarnedStreakBadges() {
    List<int> earnedBadges = [];
    List<int> streakMilestones = [1, 3, 7, 14, 30, 50, 100, 365];

    for (int milestone in streakMilestones) {
      if (_streakManager.currentStreak >= milestone) {
        earnedBadges.add(milestone);
      }
    }

    return earnedBadges;
  }

  Future<void> _saveUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', _userName);
    await prefs.setString('user_gender', _selectedGender);
  }

  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: _userName);
    String tempGender = _selectedGender;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      const Color(0xFFFFE0B2).withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CustomText(
                      'Customize Profile',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3E2723),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'In-App Name',
                        labelStyle: const TextStyle(
                          color: Color(0xFF5D4037),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.7),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Color(0xFFFF9800),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: const Color(0xFFFF9800).withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Color(0xFFFF9800),
                            width: 2,
                          ),
                        ),
                      ),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const CustomText(
                      'Select Avatar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setDialogState(() {
                              tempGender = 'male';
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: tempGender == 'male'
                                  ? const LinearGradient(
                                      colors: [
                                        Color(0xFFFF9800),
                                        Color(0xFFFFB74D),
                                      ],
                                    )
                                  : null,
                              border: Border.all(
                                color: tempGender == 'male'
                                    ? Colors.transparent
                                    : Colors.grey.withOpacity(0.3),
                                width: 2,
                              ),
                              boxShadow: tempGender == 'male'
                                  ? [
                                      BoxShadow(
                                        color: const Color(0xFFFF9800)
                                            .withOpacity(0.4),
                                        blurRadius: 15,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/male_avatar.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                CustomText(
                                  'Male',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: tempGender == 'male'
                                        ? const Color.fromARGB(255, 143, 86, 0)
                                        : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setDialogState(() {
                              tempGender = 'female';
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: tempGender == 'female'
                                  ? const LinearGradient(
                                      colors: [
                                        Color(0xFFFF9800),
                                        Color(0xFFFFB74D),
                                      ],
                                    )
                                  : null,
                              border: Border.all(
                                color: tempGender == 'female'
                                    ? Colors.transparent
                                    : Colors.grey.withOpacity(0.3),
                                width: 2,
                              ),
                              boxShadow: tempGender == 'female'
                                  ? [
                                      BoxShadow(
                                        color: const Color(0xFFFF9800)
                                            .withOpacity(0.4),
                                        blurRadius: 15,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/female_avatar.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                CustomText(
                                  'Female',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: tempGender == 'female'
                                        ? const Color.fromARGB(255, 143, 86, 0)
                                        : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const CustomText(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF5D4037),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF9800),
                                  Color(0xFFFFB74D),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFFFF9800).withOpacity(0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _userName = nameController.text.trim().isEmpty
                                      ? 'Your Name'
                                      : nameController.text;
                                  _selectedGender = tempGender;
                                });
                                _saveUserData();
                                Navigator.of(context).pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: const CustomText(
                                'Save',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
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
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _profileController.dispose();
    _particleController.dispose();
    _waveController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _navigateWithFade(BuildContext context, Widget targetPage) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => targetPage,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        break;
      case 1:
        Widget assessmentScreen;
        switch (_languageState.selectedLanguage) {
          case 'Japanese':
            assessmentScreen =
                const JapaneseAssessmentScreen(selectedLanguage: 'Japanese');
            break;
          case 'Mandarin':
            assessmentScreen =
                const MandarinAssessmentScreen(selectedLanguage: 'Mandarin');
            break;
          case 'French':
            assessmentScreen =
                const FrenchAssessmentScreen(selectedLanguage: 'French');
            break;
          case 'Spanish':
            assessmentScreen =
                const SpanishAssessmentScreen(selectedLanguage: 'Spanish');
            break;
          default:
            assessmentScreen = AssessmentScreen(
                selectedLanguage: _languageState.selectedLanguage);
        }
        _navigateWithFade(context, assessmentScreen);
        break;
      case 2:
        Widget targetScreen;
        switch (_languageState.selectedLanguage) {
          case 'Japanese':
            targetScreen = const JapaneseScreen();
            break;
          case 'Mandarin':
            targetScreen = const MandarinScreen();
            break;
          case 'French':
            targetScreen = const FrenchScreen();
            break;
          case 'Spanish':
            targetScreen = const SpanishScreen();
            break;
          default:
            targetScreen = const HomeScreen();
        }
        _navigateWithFade(context, targetScreen);
        break;
      case 3:
        _navigateWithFade(context, const AboutUsScreen());
        break;
      case 4:
        _navigateWithFade(context, const SettingsScreen());
        break;
    }
  }

  Widget _buildAnimatedLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_logoText.length, (index) {
        String letter = _logoText[index];
        return AnimatedBuilder(
          animation: _logoController,
          builder: (context, child) {
            final offset = _letterAnimations[index].value;
            return Stack(
              children: [
                Transform.translate(
                  offset: Offset(0, offset * 0.15),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 20, 10, 2)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 40, 20, 5)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 60, 30, 10)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 90, 45, 15)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.85),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 5
                        ..color = const Color.fromARGB(255, 100, 50, 10)
                            .withOpacity(0.8),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 3
                        ..color = const Color.fromARGB(255, 127, 82, 14),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1,
                      shadows: [
                        Shadow(
                            color: Color(0xFFFFD700),
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFFE91E63),
                            offset: Offset(0, 0),
                            blurRadius: 30),
                        Shadow(
                            color: Color(0xFFFF9800),
                            offset: Offset(0, 2),
                            blurRadius: 8),
                        Shadow(
                            color: Colors.black45,
                            offset: Offset(0, 4),
                            blurRadius: 8),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }

  Widget _buildAvatarIcon() {
    return Container(
      width: 110,
      height: 110,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          _selectedGender == 'male'
              ? 'assets/images/male_avatar.png'
              : 'assets/images/female_avatar.png',
          width: 110,
          height: 110,
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildWithExitConfirmation(
      Scaffold(
        body: AnimatedBuilder(
          animation: _waveController,
          builder: (context, child) {
            return Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: UltraEnhancedProfilePainter(
                      particles,
                      _waveController.value,
                      waves,
                    ),
                  ),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: _buildAnimatedLogo(),
                      ),
                      const SizedBox(height: 30),
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          children: [
                            SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.3),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                parent: _profileController,
                                curve: Curves.easeOutCubic,
                              )),
                              child: FadeTransition(
                                opacity: _profileController,
                                child: Container(
                                  padding: const EdgeInsets.all(28),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.white.withOpacity(0.5),
                                        Colors.white.withOpacity(0.3),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: const Color(0xFFFF9800)
                                          .withOpacity(0.5),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFFFF9800)
                                            .withOpacity(0.3),
                                        blurRadius: 25,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFF9800),
                                              Color(0xFFFFB74D),
                                              Color(0xFFFF6F00),
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFFFF9800)
                                                  .withOpacity(0.5),
                                              blurRadius: 20,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
                                        ),
                                        child: _buildAvatarIcon(),
                                      ),
                                      const SizedBox(height: 20),
                                      CustomText(
                                        _userName,
                                        style: const TextStyle(
                                          color: Color(0xFF3E2723),
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 20, horizontal: 16),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white.withOpacity(0.4),
                                              Colors.white.withOpacity(0.2),
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            _buildStatItem('28', 'Lessons',
                                                const Color(0xFFFF9800)),
                                            Container(
                                              height: 50,
                                              width: 2,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color(0xFFFF9800)
                                                        .withOpacity(0.3),
                                                    const Color(0xFFFF9800)
                                                        .withOpacity(0.1),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            _buildStatItem('342', 'Words',
                                                const Color(0xFFFFB74D)),
                                            Container(
                                              height: 50,
                                              width: 2,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color(0xFFFF9800)
                                                        .withOpacity(0.3),
                                                    const Color(0xFFFF9800)
                                                        .withOpacity(0.1),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            _buildStreakStatItem(
                                                '${_streakManager.currentStreak}',
                                                'Streak',
                                                _streakManager),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      GestureDetector(
                                        onTap: _showEditProfileDialog,
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 14),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFFF9800),
                                                Color(0xFFFFB74D),
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            boxShadow: [
                                              BoxShadow(
                                                color: const Color(0xFFFF9800)
                                                    .withOpacity(0.4),
                                                blurRadius: 10,
                                                offset: const Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: const [
                                              Icon(
                                                Icons.edit,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                              SizedBox(width: 8),
                                              CustomText(
                                                'Edit Profile',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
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
                            const SizedBox(height: 28),
                            _buildAchievementsAndBadgesSection(),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                      EnhancedNavBar(
                        selectedIndex: _selectedIndex,
                        onItemTapped: _onItemTapped,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.3),
                color.withOpacity(0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: CustomText(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3E2723),
            ),
          ),
        ),
        const SizedBox(height: 8),
        CustomText(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF5D4037).withOpacity(0.8),
          ),
        ),
        // Add spacing to match streak item height
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _buildStreakStatItem(
      String value, String label, StreakManager streakManager) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                streakManager.getStreakColor().withOpacity(0.3),
                streakManager.getStreakColor().withOpacity(0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                streakManager.getStreakIcon(),
                color: const Color(0xFF3E2723),
                size: 20,
              ),
              const SizedBox(width: 6),
              CustomText(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E2723),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        CustomText(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF5D4037).withOpacity(0.8),
          ),
        ),
        // Streak Title
        CustomText(
          streakManager.getStreakTitle(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: streakManager.getStreakColor(),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementsAndBadgesSection() {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _profileController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      )),
      child: FadeTransition(
        opacity: CurvedAnimation(
          parent: _profileController,
          curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.4),
                Colors.white.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: const Color(0xFFFF9800).withOpacity(0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF9800).withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFF9800),
                          Color(0xFFFFB74D),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF9800).withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const CustomText(
                    'Progress & Rewards',
                    style: TextStyle(
                      color: Color(0xFF3E2723),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Stack(
                  children: [
                    AnimatedAlign(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      alignment: _selectedTab == 0
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: FractionallySizedBox(
                        widthFactor: 0.5,
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF9800),
                                Color(0xFFFFB74D),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF9800).withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedTab = 0;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      Icons.workspace_premium,
                                      key: ValueKey<bool>(_selectedTab == 0),
                                      color: _selectedTab == 0
                                          ? Colors.white
                                          : const Color(0xFF5D4037),
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: _selectedTab == 0
                                          ? Colors.white
                                          : const Color(0xFF5D4037),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    child: const CustomText('Achievements'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedTab = 1;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      Icons.military_tech,
                                      key: ValueKey<bool>(_selectedTab == 1),
                                      color: _selectedTab == 1
                                          ? Colors.white
                                          : const Color(0xFF5D4037),
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: _selectedTab == 1
                                          ? Colors.white
                                          : const Color(0xFF5D4037),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    child: const CustomText('Badges'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  layoutBuilder:
                      (Widget? currentChild, List<Widget> previousChildren) {
                    return Stack(
                      alignment: Alignment.topLeft,
                      children: <Widget>[
                        ...previousChildren,
                        if (currentChild != null) currentChild,
                      ],
                    );
                  },
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    final isAchievements =
                        (child.key as ValueKey<int>).value == 0;
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: isAchievements
                            ? const Offset(-1.0, 0)
                            : const Offset(1.0, 0),
                        end: Offset.zero,
                      ).animate(CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                      )),
                      child: FadeTransition(
                        opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve:
                                const Interval(0.3, 1.0, curve: Curves.easeIn),
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: _selectedTab == 0
                      ? Container(
                          key: const ValueKey<int>(0),
                          child: _buildAchievementsContent(),
                        )
                      : Container(
                          key: const ValueKey<int>(1),
                          child: _buildBadgesContent(),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementsContent() {
    final achievements = [
      {
        'icon': Icons.quiz,
        'title': 'Quiz Master',
        'description': 'Complete 10 quizzes',
        'progress': 7.0,
        'total': 10.0,
        'color': const Color(0xFF2196F3),
      },
      {
        'icon': Icons.record_voice_over,
        'title': 'Pronunciation Pro',
        'description': 'Perfect 5 pronunciation exercises',
        'progress': 3.0,
        'total': 5.0,
        'color': const Color(0xFFE91E63),
      },
      {
        'icon': Icons.draw,
        'title': 'Tracing Expert',
        'description': 'Complete 20 tracing exercises',
        'progress': 15.0,
        'total': 20.0,
        'color': const Color(0xFF9C27B0),
      },
      {
        'icon': Icons.theater_comedy,
        'title': 'Scenario Specialist',
        'description': 'Master 8 scenario-based exercises',
        'progress': 5.0,
        'total': 8.0,
        'color': const Color(0xFF4CAF50),
      },
      {
        'icon': Icons.flag,
        'title': 'Japanese Journey',
        'description': 'Complete 15 Japanese lessons',
        'progress': 8.0,
        'total': 15.0,
        'color': const Color(0xFFFF5722),
      },
      {
        'icon': Icons.language,
        'title': 'Mandarin Master',
        'description': 'Complete 15 Mandarin lessons',
        'progress': 6.0,
        'total': 15.0,
        'color': const Color(0xFFFF9800),
      },
      {
        'icon': Icons.tour,
        'title': 'French Fluency',
        'description': 'Complete 15 French lessons',
        'progress': 4.0,
        'total': 15.0,
        'color': const Color(0xFF3F51B5),
      },
      {
        'icon': Icons.flight,
        'title': 'Spanish Speaker',
        'description': 'Complete 15 Spanish lessons',
        'progress': 10.0,
        'total': 15.0,
        'color': const Color(0xFFFFC107),
      },
      {
        'icon': Icons.psychology,
        'title': 'Quiz Champion',
        'description': 'Score 90%+ on 5 quizzes',
        'progress': 2.0,
        'total': 5.0,
        'color': const Color(0xFF00BCD4),
      },
      {
        'icon': Icons.mic,
        'title': 'Voice Master',
        'description': 'Perfect 20 pronunciation tests',
        'progress': 8.0,
        'total': 20.0,
        'color': const Color(0xFFE91E63),
      },
      {
        'icon': Icons.edit,
        'title': 'Writing Wizard',
        'description': 'Complete 50 tracing exercises',
        'progress': 22.0,
        'total': 50.0,
        'color': const Color(0xFF673AB7),
      },
      {
        'icon': Icons.people,
        'title': 'Scenario Pro',
        'description': 'Complete 25 scenarios',
        'progress': 12.0,
        'total': 25.0,
        'color': const Color(0xFF009688),
      },
    ];

    return Column(
      children: [
        ...achievements.map((achievement) {
          double progress = achievement['progress'] as double;
          double total = achievement['total'] as double;
          double percentage = progress / total;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.4),
                  Colors.white.withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: (achievement['color'] as Color).withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        (achievement['color'] as Color).withOpacity(0.4),
                        (achievement['color'] as Color).withOpacity(0.2),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    achievement['icon'] as IconData,
                    color: achievement['color'] as Color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        achievement['title'] as String,
                        style: const TextStyle(
                          color: Color(0xFF3E2723),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      CustomText(
                        achievement['description'] as String,
                        style: TextStyle(
                          color: const Color(0xFF5D4037).withOpacity(0.7),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: percentage,
                                backgroundColor: Colors.grey.withOpacity(0.2),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  achievement['color'] as Color,
                                ),
                                minHeight: 6,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          CustomText(
                            '${progress.toInt()}/${total.toInt()}',
                            style: TextStyle(
                              color: achievement['color'] as Color,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildBadgesContent() {
    final earnedStreakBadges = _getEarnedStreakBadges();

    // Define streak badges with milestones
    final streakBadges = [
      {
        'days': 1,
        'icon': Icons.star,
        'label': 'First Day',
        'color': const Color(0xFFFFD700)
      },
      {
        'days': 3,
        'icon': Icons.local_fire_department,
        'label': '3 Day\nStreak',
        'color': const Color(0xFFFF9800)
      },
      {
        'days': 7,
        'icon': Icons.local_fire_department,
        'label': '7 Day\nStreak',
        'color': const Color(0xFFFF6F00)
      },
      {
        'days': 14,
        'icon': Icons.whatshot,
        'label': '14 Day\nStreak',
        'color': const Color(0xFFE65100)
      },
      {
        'days': 30,
        'icon': Icons.whatshot,
        'label': '30 Day\nStreak',
        'color': const Color(0xFFD84315)
      },
      {
        'days': 50,
        'icon': Icons.whatshot,
        'label': '50 Day\nStreak',
        'color': const Color(0xFFBF360C)
      },
      {
        'days': 100,
        'icon': Icons.local_fire_department,
        'label': '100 Day\nStreak',
        'color': const Color(0xFFE91E63)
      },
      {
        'days': 365,
        'icon': Icons.emoji_events,
        'label': '1 Year\nStreak',
        'color': const Color(0xFF9C27B0)
      },
    ];

    // Other achievement badges
    final otherBadges = [
      {
        'icon': Icons.school,
        'label': '10 Lessons',
        'color': const Color(0xFF2196F3),
        'earned': true
      },
      {
        'icon': Icons.military_tech,
        'label': '100 Words',
        'color': const Color(0xFF4CAF50),
        'earned': true
      },
      {
        'icon': Icons.language,
        'label': 'Polyglot',
        'color': const Color(0xFF00BCD4),
        'earned': false
      },
      {
        'icon': Icons.workspace_premium,
        'label': '50 Lessons',
        'color': const Color(0xFF673AB7),
        'earned': false
      },
      {
        'icon': Icons.flash_on,
        'label': 'Speed\nLearner',
        'color': const Color(0xFFFFEB3B),
        'earned': false
      },
      {
        'icon': Icons.calendar_today,
        'label': 'Monthly',
        'color': const Color(0xFF3F51B5),
        'earned': false
      },
      {
        'icon': Icons.nights_stay,
        'label': 'Night Owl',
        'color': const Color(0xFF5C6BC0),
        'earned': false
      },
      {
        'icon': Icons.wb_sunny,
        'label': 'Early Bird',
        'color': const Color(0xFFFFC107),
        'earned': false
      },
      {
        'icon': Icons.grade,
        'label': '500 Words',
        'color': const Color(0xFF009688),
        'earned': false
      },
      {
        'icon': Icons.auto_awesome,
        'label': 'Perfect\nWeek',
        'color': const Color(0xFFFF5722),
        'earned': false
      },
    ];

    // Count earned badges
    final earnedStreakCount = earnedStreakBadges.length;
    final earnedOtherCount =
        otherBadges.where((b) => b['earned'] == true).length;
    final totalEarned = earnedStreakCount + earnedOtherCount;
    final totalBadges = streakBadges.length + otherBadges.length;

    return Column(
      children: [
        // Streak Badges Section
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFF6F00).withOpacity(0.2),
                const Color(0xFFFF9800).withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.local_fire_department,
                color: const Color(0xFFFF6F00),
                size: 20,
              ),
              const SizedBox(width: 8),
              const CustomText(
                'Streak Badges',
                style: TextStyle(
                  color: Color(0xFF3E2723),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFF6F00),
                      Color(0xFFFF9800),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomText(
                  '$earnedStreakCount/${streakBadges.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Streak Badges Grid
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
          children: streakBadges.map((badge) {
            final days = badge['days'] as int;
            final isEarned = earnedStreakBadges.contains(days);
            return _buildBadge(
              badge['icon'] as IconData,
              badge['label'] as String,
              badge['color'] as Color,
              isEarned,
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        // Other Badges Section
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2196F3).withOpacity(0.2),
                const Color(0xFF2196F3).withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.workspace_premium,
                color: const Color(0xFF2196F3),
                size: 20,
              ),
              const SizedBox(width: 8),
              const CustomText(
                'Achievement Badges',
                style: TextStyle(
                  color: Color(0xFF3E2723),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2196F3),
                      Color(0xFF42A5F5),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomText(
                  '$earnedOtherCount/${otherBadges.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Other Badges Grid
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
          children: otherBadges.map((badge) {
            return _buildBadge(
              badge['icon'] as IconData,
              badge['label'] as String,
              badge['color'] as Color,
              badge['earned'] as bool,
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        // Total Summary
        Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFF9800).withOpacity(0.25),
                const Color(0xFFFFB74D).withOpacity(0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: const Color(0xFFFF9800).withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFF9800),
                          Color(0xFFFFB74D),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const CustomText(
                    'Total Badges Earned',
                    style: TextStyle(
                      color: Color(0xFF3E2723),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFF9800),
                      Color(0xFFFFB74D),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF9800).withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: CustomText(
                  '$totalEarned / $totalBadges',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label, Color color, bool isEarned) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (context, animValue, child) {
        return Transform.scale(
          scale: animValue,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: isEarned
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        color.withOpacity(0.3),
                        color.withOpacity(0.15),
                      ],
                    )
                  : LinearGradient(
                      colors: [
                        Colors.grey.withOpacity(0.2),
                        Colors.grey.withOpacity(0.1),
                      ],
                    ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isEarned
                    ? color.withOpacity(0.5)
                    : Colors.grey.withOpacity(0.3),
                width: 2,
              ),
              boxShadow: isEarned
                  ? [
                      BoxShadow(
                        color: color.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isEarned
                        ? LinearGradient(
                            colors: [
                              color,
                              color.withOpacity(0.7),
                            ],
                          )
                        : LinearGradient(
                            colors: [
                              Colors.grey.withOpacity(0.5),
                              Colors.grey.withOpacity(0.3),
                            ],
                          ),
                    boxShadow: isEarned
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.5),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    icon,
                    color: isEarned ? Colors.white : Colors.grey[400],
                    size: 20,
                  ),
                ),
                const SizedBox(height: 6),
                CustomText(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color:
                        isEarned ? const Color(0xFF3E2723) : Colors.grey[600],
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
