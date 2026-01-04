import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'settings.dart';
import 'about_us.dart';
import 'spanish_screen.dart';
import 'spanish_pronounce.dart';
import 'spanish_tracing.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class SpanishAssessmentScreen extends StatefulWidget {
  final String selectedLanguage;

  const SpanishAssessmentScreen({super.key, required this.selectedLanguage});

  @override
  State<SpanishAssessmentScreen> createState() =>
      _SpanishAssessmentScreenState();
}

class _SpanishAssessmentScreenState extends State<SpanishAssessmentScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 1;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _fanController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  List<FlamencoFan> fans = [];
  final int fanCount = 12;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fanController = AnimationController(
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

    // Initialize Flamenco Fans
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
    _fanController.repeat();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _fanController.dispose();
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
        _navigateWithFade(context, const SpanishScreen());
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
                backgroundColor: Color(0xFF2E7D32),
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
                    Color(0xFF1B5E20),
                    Color(0xFF2E7D32),
                    Color(0xFF388E3C),
                    Color(0xFF66BB6A),
                  ],
                ),
              ),
            ),

            // Fan animation layer
            Positioned.fill(
              child: CustomPaint(
                painter: FanPainter(fans),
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
                                      'Módulos de Aprendizaje',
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
                                      'Choose your path to mastering Spanish',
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
                                    // Text to Speech - Connected to Spanish TTS screen
                                    _buildAssessmentCard(
                                      'Pronunciation',
                                      'Práctica vocal',
                                      Icons.record_voice_over,
                                      [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                                      () {
                                        // Navigate to Spanish Text-to-Speech screen
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const SpanishTextToSpeechScreen(),
                                          ),
                                        );
                                      },
                                    ),
                                    // Tracing - Connected to Spanish Tracing screen
                                    _buildAssessmentCard(
                                      'Letter Tracing',
                                      'Práctica de escritura',
                                      Icons.draw,
                                      [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                                      () {
                                        // Navigate to Spanish Tracing screen
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TracingHomePage(),
                                          ),
                                        );
                                      },
                                    ),
                                    _buildAssessmentCard(
                                      'Knowledge Test',
                                      'Quiz',
                                      Icons.quiz_outlined,
                                      [Color(0xFF388E3C), Color(0xFF81C784)],
                                      null,
                                    ),
                                    _buildAssessmentCard(
                                      'Conversation',
                                      'Práctica de diálogo',
                                      Icons.chat_bubble_outline,
                                      [Color(0xFF43A047), Color(0xFF9CCC65)],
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
                                  _buildDecoIcon('💃'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🎸'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🇪🇸'),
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

// Flamenco Fan class for animation (same as main screen)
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
        y = math.Random().nextDouble() * 800,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = math.Random().nextDouble() * 0.03 + 0.01,
        openAmount = math.Random().nextDouble() * math.pi / 3 + math.pi / 6,
        size = math.Random().nextDouble() * 25 + 35,
        opacity = math.Random().nextDouble() * 0.5 + 0.3,
        color = _getRandomFanColor();

  static Color _getRandomFanColor() {
    List<Color> colors = [
      Color(0xFFC62828),
      Color(0xFFD32F2F),
      Color(0xFFF44336),
      Color(0xFFFFC107),
      Color(0xFFFFFFFF),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    rotation += rotationSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.8 + 0.3);
    }
  }
}

// Custom painter for Flamenco fans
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
