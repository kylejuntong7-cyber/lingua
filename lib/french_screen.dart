import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'settings.dart';
import 'home_page.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'spanish_screen.dart';
import 'about_us.dart';
import 'french_assessment.dart';
import 'french_lesson.dart' as lessons;
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';
import 'package:lingua/croissant_game.dart';

class FrenchScreen extends StatefulWidget {
  const FrenchScreen({super.key});

  @override
  State<FrenchScreen> createState() => _FrenchScreenState();
}

class _FrenchScreenState extends State<FrenchScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 2;
  late AnimationController _logoController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _eiffelController;
  late AnimationController _confettiController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final String _logoText = "LINGUA LEARN";
  final LanguageState _languageState = LanguageState();
  List<EiffelTower> eiffelTowers = [];
  List<ConfettiItem> confettiItems = [];
  final int towerCount = 15;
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

    // Eiffel Tower animation controller
    _eiffelController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    // Confetti animation controller
    _confettiController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    // Initialize Eiffel Towers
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
    _eiffelController.repeat();

    // Set the current language and listen to changes
    _languageState.setLanguage('French');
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
    _eiffelController.dispose();
    _confettiController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _triggerConfetti(String emoji) {
    setState(() {
      _isConfettiActive = true;
      // Add 15-20 confetti items for smooth performance
      int count = 15 + math.Random().nextInt(6);
      final size = MediaQuery.of(context).size;
      // Position confetti to pop from center of screen (behind Get Started button)
      final centerX = size.width / 2;
      final centerY = size.height * 0.55; // Approximate button position
      
      for (int i = 0; i < count; i++) {
        confettiItems.add(ConfettiItem.fromCenter(emoji, size, centerX, centerY));
      }
    });

    // Start the confetti animation if not already running
    if (!_confettiController.isAnimating) {
      _confettiController.repeat();
    }

    // Stop adding new confetti after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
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
      MaterialPageRoute(builder: (context) => lessons.FrenchLessons()),
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        _navigateWithFade(context, const ProfileScreen());
        break;
      case 1:
        _navigateWithFade(
            context, const FrenchAssessmentScreen(selectedLanguage: 'French'));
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
      case 'French':
        break; // Stay on current screen
      case 'Japanese':
        _navigateWithFade(context, const JapaneseScreen());
        break;
      case 'Mandarin':
        _navigateWithFade(context, const MandarinScreen());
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
                    // Fallback if image fails to load
                    return Container(
                      decoration: BoxDecoration(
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
            // Background gradient - French blue theme
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF001F54),
                    Color(0xFF0055A4),
                    Color(0xFF2B7FDB),
                    Color(0xFF5B9BD5),
                  ],
                ),
              ),
            ),

            // Eiffel Tower animation layer
            Positioned.fill(
              child: CustomPaint(
                painter: EiffelTowerPainter(eiffelTowers),
              ),
            ),

            // Confetti animation layer (behind main content)
            if (confettiItems.isNotEmpty)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: ConfettiPainter(confettiItems),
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
                              dropdownColor: Color(0xFF002395),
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
                                          value != 'French',
                                  child: CustomText(
                                    value,
                                    style: TextStyle(
                                      color: (value ==
                                                  _languageState
                                                      .defaultLanguage ||
                                              value == 'French')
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
                              // Welcome section with French text
                              Container(
                                padding: const EdgeInsets.all(32),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.5),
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
                                    // Large French greeting
                                    const CustomText(
                                      'Bienvenue',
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

                                    // Pronunciation guide
                                    const CustomText(
                                      'byɛ̃vəny',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFFE8F4FF),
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
                                      'Embark on your journey to master the elegant and romantic French language',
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
                                      Color(0xFF002395),
                                      Color(0xFF0055A4),
                                      Color(0xFF2B7FDB),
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
                                        'COMMENCER GET STARTED',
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
                                          color: Color(0xFF0055A4),
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 30),

                              // Interactive confetti buttons - French themed
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildInteractiveIcon('🗼'),
                                  const SizedBox(width: 20),
                                  _buildInteractiveIcon('🥐'),
                                  const SizedBox(width: 20),
                                  _buildInteractiveIcon('🇫🇷'),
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

Widget _buildInteractiveIcon(String emoji) {
  return InkWell(
    onTap: () {
      if (emoji == '🥐') {
        // Trigger confetti first, then navigate to Croissant Game after a short delay
        _triggerConfetti(emoji);
        Future.delayed(const Duration(milliseconds: 500), () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CroissantGame(),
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

// Confetti Item class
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

  ConfettiItem(this.emoji, this.screenSize)
      : x = math.Random().nextDouble() * screenSize.width,
        y = -50,
        vx = (math.Random().nextDouble() - 0.5) * 3,
        vy = math.Random().nextDouble() * 2 + 2,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.2,
        size = math.Random().nextDouble() * 20 + 25,
        opacity = math.Random().nextDouble() * 0.5 + 0.5;

  // Constructor for explosion effect from center
  ConfettiItem.fromCenter(this.emoji, this.screenSize, double centerX, double centerY)
      : x = centerX + (math.Random().nextDouble() - 0.5) * 60,
        y = centerY + (math.Random().nextDouble() - 0.5) * 60,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.3,
        size = math.Random().nextDouble() * 20 + 30,
        opacity = math.Random().nextDouble() * 0.4 + 0.6 {
    // Create explosion effect - items shoot out in all directions
    final angle = math.Random().nextDouble() * 2 * math.pi;
    final speed = math.Random().nextDouble() * 5 + 3;
    vx = math.cos(angle) * speed;
    vy = math.sin(angle) * speed - 2; // Initial upward bias
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    vy += 0.15; // Gravity effect
    vx *= 0.98; // Air resistance
  }

  bool isOffScreen() {
    return y > screenSize.height + 100 || 
           x < -100 || 
           x > screenSize.width + 100;
  }
}

// Custom painter for Confetti
class ConfettiPainter extends CustomPainter {
  final List<ConfettiItem> confettiItems;

  ConfettiPainter(this.confettiItems);

  @override
  void paint(Canvas canvas, Size size) {
    for (var item in confettiItems) {
      canvas.save();
      canvas.translate(item.x, item.y);
      canvas.rotate(item.rotation);

      // Draw emoji as text
      final textPainter = TextPainter(
        text: TextSpan(
          text: item.emoji,
          style: TextStyle(
            fontSize: item.size,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      
      // Add shadow/glow effect
      final shadowPaint = Paint()
        ..color = Colors.white.withOpacity(item.opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      
      canvas.drawCircle(
        Offset.zero,
        item.size / 2,
        shadowPaint,
      );
      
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

// Eiffel Tower class for animation (unchanged)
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
        y = math.Random().nextDouble() * 800,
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
      Color(0xFFFFFFFF), // White
      Color(0xFFE8F4FF), // Light blue
      Color(0xFF87CEEB), // Sky blue
      Color(0xFF5B9BD5), // Medium blue
      Color(0xFFB0C4DE), // Light steel blue
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    swing += swingSpeed;

    // Reset position when tower goes off screen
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

// Custom painter for Eiffel Towers (unchanged)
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

    // Draw the four legs at the base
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

    // Draw arch at base
    Path arch = Path();
    arch.moveTo(-tower.size * 0.22, tower.size * 0.15);
    arch.quadraticBezierTo(
        0, tower.size * 0.25, tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(arch, strokePaint);

    // First platform (wider)
    canvas.drawLine(
      Offset(-tower.size * 0.22, tower.size * 0.15),
      Offset(tower.size * 0.22, tower.size * 0.15),
      strokePaint,
    );

    // Lattice work on lower section
    for (double i = 0.15; i < 0.45; i += 0.08) {
      canvas.drawLine(
        Offset(-tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        Offset(tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        thinStrokePaint,
      );
    }

    // Middle section legs
    Path leftMiddle = Path();
    leftMiddle.moveTo(-tower.size * 0.22, tower.size * 0.15);
    leftMiddle.lineTo(-tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(leftMiddle, strokePaint);

    Path rightMiddle = Path();
    rightMiddle.moveTo(tower.size * 0.22, tower.size * 0.15);
    rightMiddle.lineTo(tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(rightMiddle, strokePaint);

    // Second platform
    canvas.drawLine(
      Offset(-tower.size * 0.12, -tower.size * 0.05),
      Offset(tower.size * 0.12, -tower.size * 0.05),
      strokePaint,
    );

    // Lattice work on middle section
    for (double i = -0.05; i > -0.15; i -= 0.06) {
      double width = 0.12 - ((-0.05 - i) * 0.4);
      canvas.drawLine(
        Offset(-tower.size * width, tower.size * i),
        Offset(tower.size * width, tower.size * i),
        thinStrokePaint,
      );
    }

    // Top section
    Path leftTop = Path();
    leftTop.moveTo(-tower.size * 0.12, -tower.size * 0.05);
    leftTop.lineTo(-tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(leftTop, strokePaint);

    Path rightTop = Path();
    rightTop.moveTo(tower.size * 0.12, -tower.size * 0.05);
    rightTop.lineTo(tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(rightTop, strokePaint);

    // Third platform
    canvas.drawLine(
      Offset(-tower.size * 0.05, -tower.size * 0.28),
      Offset(tower.size * 0.05, -tower.size * 0.28),
      strokePaint,
    );

    // Observation deck (small rectangle)
    Path deck = Path();
    deck.moveTo(-tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.04, -tower.size * 0.32);
    deck.lineTo(-tower.size * 0.04, -tower.size * 0.32);
    deck.close();
    canvas.drawPath(deck, towerPaint);
    canvas.drawPath(deck, strokePaint);

    // Spire
    Path spire = Path();
    spire.moveTo(0, -tower.size * 0.32);
    spire.lineTo(tower.size * 0.02, -tower.size * 0.38);
    spire.lineTo(-tower.size * 0.02, -tower.size * 0.38);
    spire.close();
    canvas.drawPath(spire, towerPaint);

    // Antenna
    Paint antennaPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawLine(
      Offset(0, -tower.size * 0.38),
      Offset(0, -tower.size * 0.52),
      antennaPaint,
    );

    // Cross beams for structural detail
    for (int i = 0; i < 3; i++) {
      double yPos = tower.size * (0.35 - i * 0.08);
      double width = 0.35 - i * 0.05;
      canvas.drawLine(
        Offset(-tower.size * width, yPos),
        Offset(tower.size * width, yPos),
        thinStrokePaint,
      );
    }

    // Draw glow effect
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