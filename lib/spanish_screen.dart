import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'settings.dart';
import 'home_page.dart';
import 'japanese_screen.dart';
import 'french_screen.dart';
import 'mandarin_screen.dart';
import 'about_us.dart';
import 'spanish_assessment.dart';
import 'spanish_lessons.dart' as lessons;
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';
import 'package:lingua/flamenco_rhythm_game.dart';

class SpanishScreen extends StatefulWidget {
  const SpanishScreen({super.key});

  @override
  State<SpanishScreen> createState() => _SpanishScreenState();
}

class _SpanishScreenState extends State<SpanishScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 2;
  late AnimationController _logoController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _fanController;
  late AnimationController _confettiController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final String _logoText = "LINGUA LEARN";
  final LanguageState _languageState = LanguageState();
  List<FlamencoFan> fans = [];
  List<ConfettiItem> confettiItems = [];
  final int fanCount = 15;
  bool _isConfettiActive = false;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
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

    _fanController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    _confettiController = AnimationController(
      duration: const Duration(seconds: 100000),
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

    _confettiController.addListener(() {
      if (_isConfettiActive) {
        setState(() {
          confettiItems.removeWhere((item) => item.isOffScreen());
          for (var item in confettiItems) {
            item.update();
          }
        });
      }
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
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack));

    _logoController.repeat(reverse: true);
    _fadeController.forward();
    _slideController.forward();
    _fanController.repeat();

    _languageState.setLanguage('Spanish');
    _languageState.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _fanController.dispose();
    _confettiController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _triggerConfetti(String emoji) {
    setState(() {
      _isConfettiActive = true;
      int count = 8 + math.Random().nextInt(4); // Reduced from 15-20 to 8-12
      final size = MediaQuery.of(context).size;
      final centerX = size.width / 2;
      final centerY = size.height * 0.55;
      
      for (int i = 0; i < count; i++) {
        confettiItems.add(ConfettiItem.fromCenter(emoji, size, centerX, centerY));
      }
    });

    if (!_confettiController.isAnimating) {
      _confettiController.repeat();
    }

    Future.delayed(const Duration(seconds: 2), () { // Reduced from 3 to 2 seconds
      if (mounted) {
        setState(() {
          _isConfettiActive = false;
        });
      }
    });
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

  void _navigateToMain() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => lessons.SpanishLessons()),
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        _navigateWithFade(context, const ProfileScreen());
        break;
      case 1:
        _navigateWithFade(context,
            const SpanishAssessmentScreen(selectedLanguage: 'Spanish'));
        break;
      case 2:
        _navigateWithFade(context, const HomeScreen());
        break;
      case 3:
        _navigateWithFade(context, const AboutUsScreen());
        break;
      case 4:
        _navigateWithFade(context, const SettingsScreen());
        break;
    }
  }

  void _onLanguageSelected(String language) {
    if (language == _languageState.defaultLanguage) return;

    _languageState.setLanguage(language);

    switch (language) {
      case 'Spanish':
        break;
      case 'Japanese':
        _navigateWithFade(context, const JapaneseScreen());
        break;
      case 'French':
        _navigateWithFade(context, const FrenchScreen());
        break;
      case 'Mandarin':
        _navigateWithFade(context, const MandarinScreen());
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
                    color: const Color(0xFFFFC107).withOpacity(0.5),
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
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFFFC107),
                            Color(0xFF66BB6A),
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
                CustomText(
                  'LINGUA',
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.5,
                    height: 1.0,
                    shadows: const [
                      Shadow(
                        color: Color(0xFFFFC107),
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
                ),
                const SizedBox(height: 2),
                CustomText(
                  'LEARN',
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.5,
                    height: 1.0,
                    shadows: const [
                      Shadow(
                        color: Color(0xFFFFC107),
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
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildWithExitConfirmation(
      Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF1B5E20),
                    Color(0xFF2E7D32),
                    Color(0xFF388E3C),
                    Color(0xFF66BB6A),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: CustomPaint(
                painter: FanPainter(fans),
              ),
            ),
            if (confettiItems.isNotEmpty)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: ConfettiPainter(confettiItems),
                  ),
                ),
              ),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                        Expanded(child: _buildAnimatedLogo()),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _languageState.selectedLanguage,
                              dropdownColor: Color(0xFF2E7D32),
                              icon: const Icon(Icons.arrow_drop_down,
                                  color: Colors.white),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              onChanged: (String? newValue) {
                                if (newValue != null &&
                                    newValue !=
                                        _languageState.defaultLanguage) {
                                  _onLanguageSelected(newValue);
                                }
                              },
                              items: LanguageState.availableLanguages
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  enabled:
                                      value != _languageState.defaultLanguage &&
                                          value != 'Spanish',
                                  child: CustomText(
                                    value,
                                    style: TextStyle(
                                      color: (value ==
                                                  _languageState
                                                      .defaultLanguage ||
                                              value == 'Spanish')
                                          ? Colors.grey.shade400
                                          : Colors.white,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(32),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(25),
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
                                      '¡Bienvenido!',
                                      style: TextStyle(
                                        fontSize: 52,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black54,
                                            offset: Offset(2, 2),
                                            blurRadius: 4,
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 16),
                                    const CustomText(
                                      'bee-en-veh-NEE-doh',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        letterSpacing: 1.2,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    const CustomText(
                                      'Welcome!',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white70,
                                        fontStyle: FontStyle.italic,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 32),
                                    const CustomText(
                                      'Begin your adventure learning the passionate and vibrant Spanish language',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        height: 1.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 50),
                              Container(
                                width: double.infinity,
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF66BB6A),
                                      Color(0xFF81C784),
                                      Color(0xFFA5D6A7),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 15,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: _navigateToMain,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const CustomText(
                                        '¡Empezar!',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      const CustomText(
                                        'GET STARTED',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.arrow_forward,
                                          color: Color(0xFF1B5E20),
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildInteractiveIcon('💃'),
                                  const SizedBox(width: 20),
                                  _buildInteractiveIcon('🎸'),
                                  const SizedBox(width: 20),
                                  _buildInteractiveIcon('🌮'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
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
        ),
      ),
    );
  }

  Widget _buildInteractiveIcon(String emoji) {
    return InkWell(
      onTap: () {
        if (emoji == '🎸') {
          // Trigger confetti first, then navigate to Flamenco Rhythm Game
          _triggerConfetti(emoji);
          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FlamencoRhythmGame(),
              ),
            );
          });
        } else {
          // Just trigger confetti for other emojis
          _triggerConfetti(emoji);
        }
      },
      borderRadius: BorderRadius.circular(50),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.2),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: CustomText(
          emoji,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class ConfettiItem {
  double x;
  double y;
  late double vx;
  late double vy;
  double rotation;
  double rotationSpeed;
  double size;
  String emoji;
  double opacity;
  final Size screenSize;

  ConfettiItem.fromCenter(this.emoji, this.screenSize, double centerX, double centerY)
      : x = centerX + (math.Random().nextDouble() - 0.5) * 60,
        y = centerY + (math.Random().nextDouble() - 0.5) * 60,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.3,
        size = math.Random().nextDouble() * 20 + 30,
        opacity = math.Random().nextDouble() * 0.4 + 0.6 {
    final angle = math.Random().nextDouble() * 2 * math.pi;
    final speed = math.Random().nextDouble() * 5 + 3;
    vx = math.cos(angle) * speed;
    vy = math.sin(angle) * speed - 2;
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    vy += 0.15;
    vx *= 0.98;
  }

  bool isOffScreen() {
    return y > screenSize.height + 100 || 
           x < -100 || 
           x > screenSize.width + 100;
  }
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiItem> confettiItems;

  ConfettiPainter(this.confettiItems);

  @override
  void paint(Canvas canvas, Size size) {
    for (var item in confettiItems) {
      canvas.save();
      canvas.translate(item.x, item.y);
      canvas.rotate(item.rotation);

      final textPainter = TextPainter(
        text: TextSpan(
          text: item.emoji,
          style: TextStyle(fontSize: item.size),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      
      final shadowPaint = Paint()
        ..color = Colors.white.withOpacity(item.opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      
      canvas.drawCircle(Offset.zero, item.size / 2, shadowPaint);
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class FlamencoFan {
  double x, y, vy, rotation, rotationSpeed, openAmount, openSpeed, size, opacity;
  Color color;

  FlamencoFan()
      : x = math.Random().nextDouble() * 400,
        y = math.Random().nextDouble() * 800,
        vy = -(math.Random().nextDouble() * 0.6 + 0.2),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = math.Random().nextDouble() * 0.03 + 0.01,
        openAmount = math.Random().nextDouble() * math.pi / 3 + math.pi / 6,
        openSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        size = math.Random().nextDouble() * 25 + 35,
        opacity = math.Random().nextDouble() * 0.4 + 0.3,
        color = _getRandomFanColor();

  static Color _getRandomFanColor() {
    List<Color> colors = [
      Color(0xFFC62828),
      Color(0xFFD32F2F),
      Color(0xFFF44336),
      Color(0xFFFFC107),
      Color(0xFF000000),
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
      canvas.drawLine(Offset.zero, Offset(math.cos(angle) * fan.size, math.sin(angle) * fan.size), ribPaint);
    }

    Paint fabricPaint = Paint()
      ..color = fan.color.withOpacity(fan.opacity)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < ribCount; i++) {
      double angle1 = startAngle + angleStep * i;
      double angle2 = startAngle + angleStep * (i + 1);

      Path sectionPath = Path();
      sectionPath.moveTo(0, 0);
      sectionPath.lineTo(math.cos(angle1) * fan.size, math.sin(angle1) * fan.size);

      for (double t = 0; t <= 1; t += 0.1) {
        double angle = angle1 + (angle2 - angle1) * t;
        sectionPath.lineTo(math.cos(angle) * fan.size, math.sin(angle) * fan.size);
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

    canvas.drawLine(Offset.zero, Offset(0, fan.size * 0.3), handlePaint);

    Paint glowPaint = Paint()
      ..color = fan.color.withOpacity(fan.opacity * 0.2)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, fan.size * 0.4);

    Path glowPath = Path();
    glowPath.moveTo(0, 0);
    for (double t = 0; t <= 1; t += 0.05) {
      double angle = startAngle + fan.openAmount * t;
      glowPath.lineTo(math.cos(angle) * fan.size, math.sin(angle) * fan.size);
    }
    glowPath.close();
    canvas.drawPath(glowPath, glowPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}