import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'profile.dart';
import 'about_us.dart';
import 'mandarin_screen.dart';
import 'settings.dart';
import 'mandarin_pronounce.dart';
import 'mandarin_tracing.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class MandarinAssessmentScreen extends StatefulWidget {
  final String selectedLanguage;

  const MandarinAssessmentScreen({super.key, required this.selectedLanguage});

  @override
  State<MandarinAssessmentScreen> createState() =>
      _MandarinAssessmentScreenState();
}

class _MandarinAssessmentScreenState extends State<MandarinAssessmentScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 1;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _lanternController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late List<Animation<double>> _letterAnimations;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  List<ChineseLantern> lanterns = [];
  final int lanternCount = 12;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _lanternController = AnimationController(
      duration: const Duration(seconds: 25),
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

    for (int i = 0; i < lanternCount; i++) {
      lanterns.add(ChineseLantern());
    }

    _lanternController.addListener(() {
      setState(() {
        for (var lantern in lanterns) {
          lantern.update();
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
    _lanternController.repeat();
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _lanternController.dispose();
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
        _navigateWithFade(context, const MandarinScreen());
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
                backgroundColor: Color(0xFFFF6B00),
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
                                      '学习模块',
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
                                      'Choose your path to mastering Mandarin',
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
                                      '语音练习',
                                      Icons.record_voice_over,
                                      [
                                        const Color(0xFFFF6B00),
                                        const Color(0xFFFFAE00),
                                      ],
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TranslateScreen(),
                                          ),
                                        );
                                      },
                                    ),
                                    _buildAssessmentCard(
                                      'Character Tracing',
                                      '描红',
                                      Icons.gesture,
                                      [
                                        const Color(0xFFFF8F00),
                                        const Color(0xFFFFB300),
                                      ],
                                      () {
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
                                      '测验',
                                      Icons.quiz_outlined,
                                      [
                                        const Color(0xFFFF9800),
                                        const Color(0xFFFFCA28),
                                      ],
                                      null,
                                    ),
                                    _buildAssessmentCard(
                                      'Conversation',
                                      '情景对话',
                                      Icons.chat_bubble_outline,
                                      [
                                        const Color(0xFFFFAB00),
                                        const Color(0xFFFFD54F),
                                      ],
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
                                  _buildDecoIcon('🏮'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🐉'),
                                  const SizedBox(width: 16),
                                  _buildDecoIcon('🎋'),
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
        y = 800 + math.Random().nextDouble() * 200,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        swing = math.Random().nextDouble() * 2 * math.pi,
        swingSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        swingAmount = math.Random().nextDouble() * 15 + 10,
        size = math.Random().nextDouble() * 30 + 40,
        opacity = math.Random().nextDouble() * 0.5 + 0.4,
        color = _getRandomLanternColor();

  static Color _getRandomLanternColor() {
    List<Color> colors = [
      Color(0xFFFF0000),
      Color(0xFFDC143C),
      Color(0xFFFF4500),
      Color(0xFFFFD700),
      Color(0xFFFF6347),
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

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(0, lantern.size * 0.52),
        width: lantern.size * 0.65,
        height: lantern.size * 0.08,
      ),
      rimPaint,
    );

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

    Paint stringPaint = Paint()
      ..color = Colors.black.withOpacity(lantern.opacity * 0.3)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, -lantern.size * 0.6),
      Offset(0, -lantern.size * 0.8),
      stringPaint,
    );

    Paint tasselPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity)
      ..style = PaintingStyle.fill;

    Path tasselPath = Path();
    tasselPath.moveTo(0, lantern.size * 0.6);
    tasselPath.lineTo(-lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.lineTo(lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.close();
    canvas.drawPath(tasselPath, tasselPaint);

    Paint glowPaint = Paint()
      ..color = lantern.color.withOpacity(lantern.opacity * 0.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, lantern.size * 0.3);

    canvas.drawRRect(lanternBody, glowPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
