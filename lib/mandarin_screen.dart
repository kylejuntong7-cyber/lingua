import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'settings.dart';
import 'home_page.dart';
import 'japanese_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'about_us.dart';
import 'mandarin_assessment.dart';
import 'mandarin_lessons.dart' as lessons;
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';
import 'dragon_game_screen.dart';

class MandarinScreen extends StatefulWidget {
  const MandarinScreen({super.key});

  @override
  State<MandarinScreen> createState() => _MandarinScreenState();
}

class _MandarinScreenState extends State<MandarinScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 2;
  late AnimationController _logoController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _lanternController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final String _logoText = "LINGUA LEARN";
  final LanguageState _languageState = LanguageState();
  List<ChineseLantern> lanterns = [];
  final int lanternCount = 20;
  List<ConfettiParticle> confettiParticles = [];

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

    // Lantern animation controller
    _lanternController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    // Initialize Chinese lanterns
    for (int i = 0; i < lanternCount; i++) {
      lanterns.add(ChineseLantern());
    }

    _lanternController.addListener(() {
      setState(() {
        for (var lantern in lanterns) {
          lantern.update();
        }
        // Update confetti particles
        confettiParticles.removeWhere((particle) => particle.isOffScreen());
        for (var particle in confettiParticles) {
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
    _lanternController.repeat();

    // Set the current language and listen to changes
    _languageState.setLanguage('Mandarin');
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
    _lanternController.dispose();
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

  void _navigateToMain() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => lessons.MandarinLessons()),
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
            const MandarinAssessmentScreen(selectedLanguage: 'Mandarin'));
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
      case 'Mandarin':
        break; // Stay on current screen
      case 'Japanese':
        _navigateWithFade(context, const JapaneseScreen());
        break;
      case 'French':
        _navigateWithFade(context, const FrenchScreen());
        break;
      case 'Spanish':
        _navigateWithFade(context, const SpanishScreen());
        break;
    }
  }

  Widget _buildAnimatedLogo() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate responsive font size
        final screenWidth = MediaQuery.of(context).size.width;
        final fontSize = (screenWidth * 0.05).clamp(18.0, 26.0);
        final logoSize = (screenWidth * 0.12).clamp(45.0, 60.0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo Image
            Container(
              width: logoSize,
              height: logoSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withOpacity(0.5),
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
                    // Fallback if image fails to load
                    return Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFFFD700),
                            Color(0xFFFF6B00),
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
            // Static Text in Column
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
                        color: Color(0xFFFFD700),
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
                        color: Color(0xFFFFD700),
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
            // Background gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFF6B00),
                    Color(0xFFFF8C00),
                    Color(0xFFFFA500),
                    Color(0xFFFFD700),
                  ],
                ),
              ),
            ),

            // Lantern animation layer
            Positioned.fill(
              child: CustomPaint(
                painter: LanternPainter(lanterns),
              ),
            ),

            // Confetti animation layer
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: ConfettiPainter(confettiParticles),
                ),
              ),
            ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Header with logo and language selector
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
                              dropdownColor: Color(0xFFFF6B00),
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
                                          value != 'Mandarin',
                                  child: CustomText(
                                    value,
                                    style: TextStyle(
                                      color: (value ==
                                                  _languageState
                                                      .defaultLanguage ||
                                              value == 'Mandarin')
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

                  // Main content area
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
                              // Welcome section with Chinese characters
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
                                    // Large Chinese greeting
                                    const CustomText(
                                      '欢迎',
                                      style: TextStyle(
                                        fontSize: 56,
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

                                    // Romanized version
                                    const CustomText(
                                      'Huānyíng!',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        letterSpacing: 1.2,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),

                                    // English translation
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

                                    // Welcome message
                                    const CustomText(
                                      'Embark on your journey to master the rich and ancient Chinese language',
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

                              // Get Started Button
                              Container(
                                width: double.infinity,
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFF6B00),
                                      Color(0xFFFFAE00),
                                      Color(0xFFFFE100),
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
                                        '开始',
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
                                          color: Color(0xFFFF6B00),
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 30),

                              // Decorative elements
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildDecoIcon('🏮'),
                                  const SizedBox(width: 20),
                                  _buildDecoIcon('🐉'),
                                  const SizedBox(width: 20),
                                  _buildDecoIcon('🎋'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Bottom navigation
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

  Widget _buildDecoIcon(String emoji) {
    return GestureDetector(
      onTap: () {
        if (emoji == '🐉') {
          // Navigate to dragon game
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const DragonGameScreen(),
            ),
          );
        } else {
          _triggerConfetti(emoji);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: CustomText(
          emoji,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  void _triggerConfetti(String emoji) {
    final screenSize = MediaQuery.of(context).size;
    setState(() {
      // Create 15-20 confetti particles for smooth performance
      for (int i = 0; i < 15; i++) {
        confettiParticles.add(ConfettiParticle(
          emoji: emoji,
          screenWidth: screenSize.width,
          screenHeight: screenSize.height,
        ));
      }
    });
  }
}

// Chinese Lantern class for animation
class ChineseLantern {
  double x;
  double y;
  double vy;
  double swing;
  double swingSpeed;
  double swingAmount;
  double size;
  Color color;
  double opacity;

  ChineseLantern()
      : x = math.Random().nextDouble() * 400,
        y = math.Random().nextDouble() * 800,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        swing = math.Random().nextDouble() * 2 * math.pi,
        swingSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        swingAmount = math.Random().nextDouble() * 15 + 10,
        size = math.Random().nextDouble() * 30 + 40,
        opacity = math.Random().nextDouble() * 0.5 + 0.4,
        color = _getRandomLanternColor();

  static Color _getRandomLanternColor() {
    List<Color> colors = [
      Color(0xFFFF0000), // Red
      Color(0xFFDC143C), // Crimson
      Color(0xFFFF4500), // Orange red
      Color(0xFFFFD700), // Gold
      Color(0xFFFF6347), // Tomato
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    swing += swingSpeed;

    // Add swinging motion
    double swingOffset = math.sin(swing) * swingAmount;

    // Reset position when lantern goes off screen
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

// Custom painter for Chinese lanterns
class LanternPainter extends CustomPainter {
  final List<ChineseLantern> lanterns;

  LanternPainter(this.lanterns);

  @override
  void paint(Canvas canvas, Size size) {
    for (var lantern in lanterns) {
      _drawLantern(canvas, lantern);
    }
  }

  void _drawLantern(Canvas canvas, ChineseLantern lantern) {
    canvas.save();

    double displayX = lantern.getSwingX();
    canvas.translate(displayX, lantern.y);

    // Draw lantern body (rounded rectangle)
    Paint bodyPaint = Paint()
      ..color = lantern.color.withOpacity(lantern.opacity)
      ..style = PaintingStyle.fill;

    RRect lanternBody = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset.zero,
        width: lantern.size * 0.6,
        height: lantern.size,
      ),
      Radius.circular(lantern.size * 0.15),
    );
    canvas.drawRRect(lanternBody, bodyPaint);

    // Draw lantern top rim
    Paint rimPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity * 0.8)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(0, -lantern.size * 0.52),
        width: lantern.size * 0.65,
        height: lantern.size * 0.08,
      ),
      rimPaint,
    );

    // Draw lantern bottom rim
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(0, lantern.size * 0.52),
        width: lantern.size * 0.65,
        height: lantern.size * 0.08,
      ),
      rimPaint,
    );

    // Draw decorative lines
    Paint linePaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity * 0.6)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(-lantern.size * 0.25, -lantern.size * 0.15),
      Offset(lantern.size * 0.25, -lantern.size * 0.15),
      linePaint,
    );

    canvas.drawLine(
      Offset(-lantern.size * 0.25, lantern.size * 0.15),
      Offset(lantern.size * 0.25, lantern.size * 0.15),
      linePaint,
    );

    // Draw hanging string
    Paint stringPaint = Paint()
      ..color = Colors.black.withOpacity(lantern.opacity * 0.3)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, -lantern.size * 0.6),
      Offset(0, -lantern.size * 0.8),
      stringPaint,
    );

    // Draw tassel at bottom
    Paint tasselPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity)
      ..style = PaintingStyle.fill;

    Path tasselPath = Path();
    tasselPath.moveTo(0, lantern.size * 0.6);
    tasselPath.lineTo(-lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.lineTo(lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.close();
    canvas.drawPath(tasselPath, tasselPaint);

    // Draw glow effect
    Paint glowPaint = Paint()
      ..color = lantern.color.withOpacity(lantern.opacity * 0.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, lantern.size * 0.3);

    canvas.drawRRect(lanternBody, glowPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Confetti Particle class
class ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  String emoji;
  double size;
  double gravity;
  double screenHeight;

  ConfettiParticle({
    required this.emoji,
    required double screenWidth,
    required double screenHeight,
  })  : x = screenWidth / 2 + (math.Random().nextDouble() - 0.5) * 80,
        y = screenHeight * 0.6, // Start from around the button area
        vx = (math.Random().nextDouble() - 0.5) * 6,
        vy = -(math.Random().nextDouble() * 6 + 4),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.15,
        size = math.Random().nextDouble() * 8 + 18,
        gravity = 0.25,
        screenHeight = screenHeight;

  void update() {
    x += vx;
    y += vy;
    vy += gravity;
    rotation += rotationSpeed;
  }

  bool isOffScreen() {
    return y > screenHeight + 50;
  }
}

// Custom painter for Confetti
class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;

  ConfettiPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      canvas.save();
      canvas.translate(particle.x, particle.y);
      canvas.rotate(particle.rotation);

      final textPainter = TextPainter(
        text: TextSpan(
          text: particle.emoji,
          style: TextStyle(fontSize: particle.size),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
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