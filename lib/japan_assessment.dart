import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'profile.dart';
import 'about_us.dart';
import 'settings.dart';
import 'japanese_screen.dart';
import 'japan_tracing.dart';
import 'japan_pronounce.dart';
import 'japan_quiz_screen.dart';
import 'japan_scenario.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class JapaneseAssessmentScreen extends StatefulWidget {
  final String selectedLanguage;

  const JapaneseAssessmentScreen({super.key, required this.selectedLanguage});

  @override
  State<JapaneseAssessmentScreen> createState() =>
      _JapaneseAssessmentScreenState();
}

class _JapaneseAssessmentScreenState extends State<JapaneseAssessmentScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 1;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _sakuraController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  List<SakuraPetal> petals = [];
  final int petalCount = 30;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    for (int i = 0; i < petalCount; i++) {
      petals.add(SakuraPetal());
    }

    _sakuraController.addListener(() {
      setState(() {
        for (var petal in petals) {
          petal.update();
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

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack));

    _logoController.repeat(reverse: true);
    _sakuraController.repeat();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _sakuraController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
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
        _navigateWithFade(context, const ProfileScreen());
        break;
      case 1:
        break;
      case 2:
        _navigateWithFade(context, const JapaneseScreen());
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final fontSize = (screenWidth * 0.05).clamp(18.0, 26.0);
        final logoSize = (screenWidth * 0.12).clamp(45.0, 60.0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: logoSize,
              height: logoSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withOpacity(0.5),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFFFB300),
                            Color(0xFFFF6F00),
                          ],
                        ),
                      ),
                      child: Icon(
                        Icons.language,
                        color: Colors.white,
                        size: logoSize * 0.5,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedBuilder(
                  animation: _logoController,
                  builder: (context, child) {
                    return CustomText(
                      'LINGUA',
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 1.5,
                        height: 1.0,
                        shadows: const [
                          Shadow(
                            color: Color(0xFFFFB300),
                            offset: Offset(0, 0),
                            blurRadius: 20,
                          ),
                          Shadow(
                            color: Colors.black38,
                            offset: Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 2),
                AnimatedBuilder(
                  animation: _logoController,
                  builder: (context, child) {
                    return CustomText(
                      'LEARN',
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 1.5,
                        height: 1.0,
                        shadows: const [
                          Shadow(
                            color: Color(0xFFFFB300),
                            offset: Offset(0, 0),
                            blurRadius: 20,
                          ),
                          Shadow(
                            color: Colors.black38,
                            offset: Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildAssessmentCard(
      String title, String subtitle, IconData icon, List<Color> colors) {
    return GestureDetector(
      onTap: () {
        switch (title) {
          case 'Character Tracing':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TracingHomePage(),
              ),
            );
            break;
          case 'Pronunciation':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TranslateScreen(),
              ),
            );
            break;
          case 'Knowledge Test':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeScreen(),
              ),
            );
            break;
          case 'Conversation':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ScenarioListScreen(),
              ),
            );
            break;
        }
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.last.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 2,
                  ),
                ),
                child: Icon(icon, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 16),
              CustomText(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black38,
                      offset: Offset(1, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              CustomText(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildWithExitConfirmation(
      Scaffold(
        body: Stack(
          children: [
            // Background gradient matching main screen
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.red[900]!,
                    Colors.red[700]!,
                    const Color.fromARGB(255, 255, 140, 0),
                    const Color.fromARGB(255, 255, 217, 0),
                  ],
                ),
              ),
            ),
            // Sakura petals
            Positioned.fill(
              child: CustomPaint(
                painter: SakuraPainter(petals),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  // Header with logo and language badge
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildAnimatedLogo(),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 2,
                                ),
                              ),
                              child: CustomText(
                                widget.selectedLanguage,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Main content area
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            children: [
                              // Welcome message container
                              Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                      width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    const CustomText(
                                      '学習モジュール',
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black38,
                                            offset: Offset(1, 1),
                                            blurRadius: 3,
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    const CustomText(
                                      'Learning Modules',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        letterSpacing: 1,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 16),
                                    CustomText(
                                      'Choose your path to mastering Japanese',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white.withOpacity(0.9),
                                        height: 1.4,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Assessment cards grid
                              Expanded(
                                child: GridView.count(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 14,
                                  childAspectRatio: 0.95,
                                  children: [
                                    _buildAssessmentCard(
                                      'Pronunciation',
                                      '音声練習',
                                      Icons.record_voice_over,
                                      [
                                        const Color(0xFFFF6B00),
                                        const Color(0xFFFFAE00),
                                      ],
                                    ),
                                    _buildAssessmentCard(
                                      'Character Tracing',
                                      '文字練習',
                                      Icons.gesture,
                                      [
                                        const Color(0xFFFF8F00),
                                        const Color(0xFFFFB300),
                                      ],
                                    ),
                                    _buildAssessmentCard(
                                      'Knowledge Test',
                                      'クイズ',
                                      Icons.quiz_outlined,
                                      [
                                        const Color(0xFFFF9800),
                                        const Color(0xFFFFCA28),
                                      ],
                                    ),
                                    _buildAssessmentCard(
                                      'Conversation',
                                      '会話練習',
                                      Icons.chat_bubble_outline,
                                      [
                                        const Color(0xFFFFAB00),
                                        const Color(0xFFFFD54F),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Decorative elements
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildDecoIcon('🌸'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('⛩️'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🍃'),
                                ],
                              ),

                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Bottom Navigation Bar
                  EnhancedNavBar(
                    selectedIndex: _selectedIndex,
                    onItemTapped: _onItemTapped,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecoIcon(String emoji) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: CustomText(
        emoji,
        style: const TextStyle(fontSize: 20),
      ),
    );
  }
}

// Sakura Petal class
class SakuraPetal {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  double size;
  Color color;
  double opacity;

  SakuraPetal()
      : x = math.Random().nextDouble() * 400,
        y = -math.Random().nextDouble() * 100,
        vx = (math.Random().nextDouble() - 0.5) * 1.5,
        vy = math.Random().nextDouble() * 1.5 + 0.5,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.05,
        size = math.Random().nextDouble() * 20 + 15,
        opacity = math.Random().nextDouble() * 0.6 + 0.2,
        color = _getRandomSakuraColor();

  static Color _getRandomSakuraColor() {
    List<Color> colors = [
      const Color(0xFFFFE4E6),
      const Color(0xFFFFB7C5),
      const Color(0xFFFFC0CB),
      const Color(0xFFFFE4E6),
      const Color(0xFFFFB7C5),
      const Color(0xFFFFFFFF),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    x += math.sin(y * 0.01) * 0.3;

    if (y > 800) {
      y = -20;
      x = math.Random().nextDouble() * 400;
      vx = (math.Random().nextDouble() - 0.5) * 1.5;
      vy = math.Random().nextDouble() * 1.5 + 0.5;
    }

    if (x > 450) {
      x = -50;
    } else if (x < -50) {
      x = 450;
    }
  }
}

class SakuraPainter extends CustomPainter {
  final List<SakuraPetal> petals;

  SakuraPainter(this.petals);

  @override
  void paint(Canvas canvas, Size size) {
    for (var petal in petals) {
      _drawSakuraPetal(canvas, petal);
    }
  }

  void _drawSakuraPetal(Canvas canvas, SakuraPetal petal) {
    canvas.save();
    canvas.translate(petal.x, petal.y);
    canvas.rotate(petal.rotation);

    Paint petalPaint = Paint()
      ..color = petal.color.withOpacity(petal.opacity)
      ..style = PaintingStyle.fill;

    Path petalPath = Path();

    for (int i = 0; i < 5; i++) {
      double angle = (i * 2 * math.pi / 5) - math.pi / 2;
      double petalLength = petal.size;
      double petalWidth = petal.size * 0.6;

      Path singlePetal = Path();
      singlePetal.moveTo(0, 0);

      double cp1x = math.cos(angle) * petalLength * 0.3;
      double cp1y = math.sin(angle) * petalLength * 0.3;
      double cp2x = math.cos(angle + 0.3) * petalWidth * 0.5;
      double cp2y = math.sin(angle + 0.3) * petalWidth * 0.5;
      double endx = math.cos(angle) * petalLength;
      double endy = math.sin(angle) * petalLength;
      double cp3x = math.cos(angle - 0.3) * petalWidth * 0.5;
      double cp3y = math.sin(angle - 0.3) * petalWidth * 0.5;

      singlePetal.cubicTo(cp1x, cp1y, cp2x, cp2y, endx, endy);
      singlePetal.cubicTo(cp3x, cp3y, cp1x, cp1y, 0, 0);

      petalPath.addPath(singlePetal, Offset.zero);
    }

    canvas.drawPath(petalPath, petalPaint);

    Paint centerPaint = Paint()
      ..color = const Color(0xFFFFD700).withOpacity(petal.opacity * 0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset.zero, petal.size * 0.15, centerPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
