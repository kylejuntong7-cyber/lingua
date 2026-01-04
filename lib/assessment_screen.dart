import 'package:flutter/material.dart';
import 'profile.dart';
import 'home_page.dart';
import 'about_us.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'settings.dart';
import 'enhanced_navbar.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class AssessmentPainter extends CustomPainter {
  final double animationValue;

  const AssessmentPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Enhanced vibrant gradient background (Deep Green to Bright Green)
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          const Color.fromARGB(255, 37, 99, 8), // Deep Green
          const Color.fromARGB(255, 23, 147, 17), // Medium Green
          const Color.fromARGB(255, 15, 115, 25), // Bright Green
          const Color.fromARGB(255, 12, 101, 20), // Vibrant Green
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Abstract wave shapes
    final shapePaint1 = Paint()..color = Colors.white.withOpacity(0.08);

    final path1 = Path()
      ..moveTo(0, size.height * 0.3)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.25,
        size.width,
        size.height * 0.35,
      )
      ..lineTo(size.width, size.height * 0.45)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.4,
        0,
        size.height * 0.45,
      )
      ..close();

    final shapePaint2 = Paint()..color = Colors.white.withOpacity(0.05);

    final path2 = Path()
      ..moveTo(0, size.height * 0.6)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.55,
        size.width,
        size.height * 0.65,
      )
      ..lineTo(size.width, size.height * 0.75)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.7,
        0,
        size.height * 0.75,
      )
      ..close();

    canvas.drawPath(path1, shapePaint1);
    canvas.drawPath(path2, shapePaint2);

    // Add animated geometric shapes (squares and circles)
    final geometryPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Animated squares
    for (int i = 0; i < 5; i++) {
      final progress = (animationValue * 2 + i * 0.4) % 1.0;
      final x = size.width * (0.15 + i * 0.2);
      final y = size.height * (0.15 + progress * 0.4);
      final size1 = 25.0 + (i % 2) * 15;
      final rotation = progress * 3.14159 * 2;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rotation);

      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: size1, height: size1),
        geometryPaint,
      );
      canvas.restore();
    }

    // Animated circles
    for (int i = 0; i < 4; i++) {
      final progress = (animationValue * 1.5 + i * 0.5) % 1.0;
      final x = size.width * (0.2 + i * 0.25);
      final y = size.height * (0.55 + progress * 0.35);
      final radius = 20.0 + (i % 3) * 12;

      canvas.drawCircle(Offset(x, y), radius, geometryPaint);
    }
    
    // Add large floating bubbles with subtle pulse
    final bubblePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 10; i++) {
      final offset = (animationValue + i * 0.2) % 2.0;
      final pulse = (animationValue * 3 + i * 0.5) % 1.0;
      final scale = 1.0 + (pulse * 0.3);

      final x = (i % 4) * size.width * 0.3 + size.width * 0.05;
      final y = (i ~/ 4) * size.height * 0.25 + offset * 50;
      final radius = (25.0 + (i % 3) * 20) * scale;

      // Create radial gradient for each bubble
      bubblePaint.shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.06),
          Colors.white.withOpacity(0.02),
          Colors.transparent,
        ],
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      canvas.drawCircle(Offset(x, y), radius, bubblePaint);
    }

    // Add sparkle effect - small twinkling dots
    final sparklePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final twinkle = ((animationValue * 4 + i * 0.3) % 1.0);
      final opacity = twinkle > 0.5 ? (1.0 - twinkle) * 2 : twinkle * 2;

      sparklePaint.color = Colors.white.withOpacity(opacity * 0.6);

      final x = (i * 37) % size.width.toInt();
      final y = (i * 53) % size.height.toInt();

      canvas.drawCircle(
        Offset(x.toDouble(), y.toDouble()),
        2.0 + opacity * 2,
        sparklePaint,
      );
    }

    // Add glow effect on first wave
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withOpacity(0.15),
          Colors.white.withOpacity(0.08),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, size.height * 0.28, size.width, 80));

    final glowPath = Path()
      ..moveTo(0, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.23,
        size.width,
        size.height * 0.33,
      )
      ..lineTo(size.width, size.height * 0.37)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.32,
        0,
        size.height * 0.37,
      )
      ..close();

    canvas.drawPath(glowPath, glowPaint);
  }

  @override
  bool shouldRepaint(AssessmentPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class AssessmentScreen extends StatefulWidget {
  final String selectedLanguage;

  const AssessmentScreen({super.key, required this.selectedLanguage});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 1;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _contentController;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late List<Animation<double>> _letterAnimations;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Background animation controller
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(
      _backgroundController,
    );

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
    _contentController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _contentController.dispose();
    _backgroundController.dispose();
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
        // Already on Assessment screen
        break;
      case 2:
        Widget targetScreen;

        switch (widget.selectedLanguage) {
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

  void _showLanguageReminder(BuildContext context) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 80,
        left: 20,
        right: 20,
        child: TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 500),
          tween: Tween(begin: 0.0, end: 1.0),
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Opacity(
                opacity: value,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFFFB300),
                          const Color(0xFFFF6F00),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.language,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CustomText(
                                'Select a Language',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              CustomText(
                                'Choose your preferred language from the dropdown',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => overlayEntry.remove(),
                          icon: const Icon(Icons.close, color: Colors.white),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    overlay.insert(overlayEntry);

    // Auto-dismiss after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  void _showAssessmentDialog(
      String title, String description, IconData icon, List<String> features) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color.fromARGB(255, 37, 99, 8),
                  const Color.fromARGB(255, 23, 147, 17),
                  const Color.fromARGB(255, 15, 115, 25),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border:
                  Border.all(color: Colors.white.withOpacity(0.3), width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFB300).withOpacity(0.4),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(icon, color: Colors.white, size: 36),
                      ),
                      const SizedBox(height: 16),
                      CustomText(
                        title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      CustomText(
                        description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Key Features:',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFFFD700),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...features
                                .map((feature) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                top: 6, right: 8),
                                            width: 6,
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFD700),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          Expanded(
                                            child: CustomText(
                                              feature,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.white
                                                    .withOpacity(0.9),
                                                height: 1.4,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                ,
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.white.withOpacity(0.2)),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(24),
                              ),
                            ),
                          ),
                          child: CustomText(
                            'Close',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 50,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            // Navigate to HomePage with reminder flag
                            Navigator.pushReplacement(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        const HomeScreen(
                                            showLanguageReminder: true),
                                transitionsBuilder: (context, animation,
                                    secondaryAnimation, child) {
                                  return FadeTransition(
                                      opacity: animation, child: child);
                                },
                                transitionDuration:
                                    const Duration(milliseconds: 400),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(24),
                              ),
                            ),
                          ),
                          child: const CustomText(
                            'Start Now',
                            style: TextStyle(
                              color: Color(0xFFFFD700),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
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
                // Deepest shadow layer - very dark, almost black
                Transform.translate(
                  offset: Offset(0, offset * 0.15),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 5, 10, 2)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Very deep shadow - nearly black green
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 10, 20, 5)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Deep shadow layer - very dark green
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 20, 50, 10)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Mid shadow layer - dark green
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 25, 70, 15)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Outer stroke layer - dark stroke that moves with animation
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
                        ..color = const Color.fromARGB(255, 15, 60, 10)
                            .withOpacity(0.8),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Inner stroke - also moves with animation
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
                        ..color = const Color.fromARGB(255, 23, 147, 17),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Animated gold letter with enhanced glow
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFD700),
                      letterSpacing: 1,
                      shadows: [
                        Shadow(
                            color: Color(0xFFFFD700),
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFFFFB300),
                            offset: Offset(0, 0),
                            blurRadius: 15),
                        Shadow(
                            color: Color(0xFF4CAF50),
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

  Widget _buildAssessmentItem(
      IconData icon, String title, String description, List<String> features) {
    return GestureDetector(
      onTap: () => _showAssessmentDialog(title, description, icon, features),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildWithExitConfirmation(
      Scaffold(
        body: AnimatedBuilder(
          animation: _backgroundAnimation,
          builder: (context, child) {
            return CustomPaint(
              painter: AssessmentPainter(
                animationValue: _backgroundAnimation.value,
              ),
              child: child,
            );
          },
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: _buildAnimatedLogo(),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: FadeTransition(
                    opacity: _contentController,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFFB300),
                                      Color(0xFFFF6F00)
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFFFB300)
                                          .withOpacity(0.4),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.assignment,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                              const SizedBox(height: 20),
                              CustomText(
                                'Learning for ${widget.selectedLanguage}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              CustomText(
                                'Choose your preferred assessment method to enhance your language skills',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 15,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildAssessmentItem(
                          Icons.record_voice_over,
                          'Text to Speech',
                          'Practice pronunciation and listening skills',
                          [
                            'Listen to native pronunciation of words and phrases',
                            'Improve your accent and speaking confidence',
                            'Audio playback at adjustable speeds',
                            'Practice listening comprehension exercises',
                          ],
                        ),
                        _buildAssessmentItem(
                          Icons.draw,
                          'Character Tracing',
                          'Learn to write characters properly',
                          [
                            'Step-by-step stroke order guidance',
                            'Interactive touch screen writing practice',
                            'Real-time feedback on your writing accuracy',
                            'Build muscle memory for proper character formation',
                          ],
                        ),
                        _buildAssessmentItem(
                          Icons.quiz,
                          'Interactive Quizzes',
                          'Test your knowledge and track progress',
                          [
                            'Multiple choice and fill-in-the-blank questions',
                            'Instant feedback on your answers',
                            'Track your progress over time',
                            'Adaptive difficulty based on your skill level',
                          ],
                        ),
                        _buildAssessmentItem(
                          Icons.menu_book,
                          'Scenario-Based Learning',
                          'Apply language in real-world situations',
                          [
                            'Practice conversations for daily situations',
                            'Learn cultural context and proper etiquette',
                            'Role-play exercises for practical skills',
                            'Build confidence for real-world interactions',
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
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
        ),
      ),
    );
  }
}
