import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'about_us.dart';
import 'french_screen.dart';
import 'settings.dart';
import 'french_pronounce.dart';
import 'french_tracing.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class FrenchAssessmentScreen extends StatefulWidget {
  final String selectedLanguage;

  const FrenchAssessmentScreen({super.key, required this.selectedLanguage});

  @override
  State<FrenchAssessmentScreen> createState() => _FrenchAssessmentScreenState();
}

class _FrenchAssessmentScreenState extends State<FrenchAssessmentScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 1;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _eiffelController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  List<EiffelTower> eiffelTowers = [];
  final int towerCount = 12;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _eiffelController = AnimationController(
      duration: const Duration(seconds: 100000),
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
    _eiffelController.repeat();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _eiffelController.dispose();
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
        _navigateWithFade(context, const FrenchScreen());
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

  Widget _buildAssessmentCard(
    String title,
    String subtitle,
    IconData icon,
    List<Color> colors,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      onTap: onTap ??
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: CustomText('$title - Coming Soon!'),
                backgroundColor: Color(0xFF0055A4),
                duration: const Duration(seconds: 2),
              ),
            );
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
            // Background gradient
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

            // Main content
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
                                      'Modules d\'Apprentissage',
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
                                      'Choose your path to mastering French',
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
                                    // Text to Speech - Connected to French TTS screen
                                    _buildAssessmentCard(
                                      'Pronunciation',
                                      'Pratique vocale',
                                      Icons.record_voice_over,
                                      [Color(0xFF0055A4), Color(0xFF2B7FDB)],
                                      () {
                                        // Navigate to French Text-to-Speech screen
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TranslateScreen(),
                                          ),
                                        );
                                      },
                                    ),
                                    // Tracing - Connected to French Tracing screen
                                    _buildAssessmentCard(
                                      'Letter Tracing',
                                      'Pratique d\'écriture',
                                      Icons.draw,
                                      [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                                      () {
                                        // Navigate to French Tracing screen
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TracingHomePage(),
                                          ),
                                        );
                                      },
                                    ),
                                    _buildAssessmentCard(
                                      'Knowledge Test',
                                      'Quiz',
                                      Icons.quiz_outlined,
                                      [Color(0xFF1E40AF), Color(0xFF60A5FA)],
                                      null,
                                    ),
                                    _buildAssessmentCard(
                                      'Conversation',
                                      'Pratique de dialogue',
                                      Icons.chat_bubble_outline,
                                      [Color(0xFF002395), Color(0xFF5B9BD5)],
                                      null,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Decorative elements
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildDecoIcon('🗼'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🥐'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🇫🇷'),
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

// Eiffel Tower class for animation (same as main screen)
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
