import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_screen.dart';
import 'home_page.dart';
import 'package:lingua/custom_text.dart';

class ModernDiagonalPainter extends CustomPainter {
  final double animationValue;

  const ModernDiagonalPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Enhanced top gradient with more vibrant colors (matching onboarding)
    final topGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFF6B00), // Vibrant Orange
          Color(0xFFFF8A00),
          Color(0xFFFFB800),
          Color(0xFFFFDD00), // Golden Yellow
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    // Enhanced bottom gradient with richer blues (matching onboarding)
    final bottomGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF1E88E5), // Vibrant Blue
          Color(0xFF1565C0),
          Color(0xFF0D47A1),
          Color(0xFF083A66), // Deep Blue
        ],
        stops: const [0.0, 0.35, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    // Draw top section
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      topGradient,
    );

    // Create flowing diagonal split with curve (matching onboarding)
    final diagonalPath = Path()
      ..moveTo(0, size.height * 0.48)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.52,
        size.width,
        size.height * 0.56,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    // Draw bottom section
    canvas.drawPath(diagonalPath, bottomGradient);

    // Add animated geometric shapes (triangles and squares)
    final geometryPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Animated triangles in top section
    for (int i = 0; i < 5; i++) {
      final progress = (animationValue * 2 + i * 0.4) % 1.0;
      final x = size.width * (0.15 + i * 0.2);
      final y = size.height * (0.1 + progress * 0.3);
      final size1 = 30.0 + (i % 2) * 20;
      final rotation = progress * 3.14159 * 2;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rotation);

      final trianglePath = Path()
        ..moveTo(0, -size1)
        ..lineTo(size1 * 0.866, size1 * 0.5)
        ..lineTo(-size1 * 0.866, size1 * 0.5)
        ..close();

      canvas.drawPath(trianglePath, geometryPaint);
      canvas.restore();
    }

    // Animated squares in bottom section
    for (int i = 0; i < 4; i++) {
      final progress = (animationValue * 1.5 + i * 0.5) % 1.0;
      final x = size.width * (0.2 + i * 0.25);
      final y = size.height * (0.6 + progress * 0.3);
      final size1 = 25.0 + (i % 2) * 15;
      final rotation = -progress * 3.14159 * 2;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rotation);

      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: size1, height: size1),
        geometryPaint,
      );
      canvas.restore();
    }

    // Add large floating bubbles with subtle pulse
    final bubblePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 12; i++) {
      final offset = (animationValue + i * 0.2) % 2.0;
      final pulse = (animationValue * 3 + i * 0.5) % 1.0;
      final scale = 1.0 + (pulse * 0.3);

      final x = (i % 4) * size.width * 0.3 + size.width * 0.05;
      final y = (i ~/ 4) * size.height * 0.3 + offset * 60;
      final radius = (30.0 + (i % 3) * 25) * scale;

      // Create radial gradient for each bubble
      bubblePaint.shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.05),
          Colors.white.withOpacity(0.01),
          Colors.transparent,
        ],
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      canvas.drawCircle(Offset(x, y), radius, bubblePaint);
    }

    // Add sparkle effect - small twinkling dots
    final sparklePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 20; i++) {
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

    // Add wave patterns along the diagonal

    // Add glow effect on diagonal line
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withOpacity(0.2),
          Colors.white.withOpacity(0.08),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, size.height * 0.46, size.width, 80));

    final glowPath = Path()
      ..moveTo(0, size.height * 0.46)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.50,
        size.width,
        size.height * 0.54,
      )
      ..lineTo(size.width, size.height * 0.58)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.54,
        0,
        size.height * 0.50,
      )
      ..close();

    canvas.drawPath(glowPath, glowPaint);
  }

  @override
  bool shouldRepaint(ModernDiagonalPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _progressController;
  late AnimationController _fadeController;
  late AnimationController _shimmerController;
  late AnimationController _backgroundController;
  late AnimationController _logoPulseController;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _progressAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _logoPulseAnimation;

  int currentStep = 0;
  final List<Map<String, dynamic>> loadingSteps = [
    {
      'text': 'Initializing application core...',
      'icon': Icons.power_settings_new_rounded,
    },
    {
      'text': 'Loading language modules...',
      'icon': Icons.language_rounded,
    },
    {
      'text': 'Configuring user preferences...',
      'icon': Icons.settings_rounded,
    },
    {
      'text': 'Preparing learning environment...',
      'icon': Icons.school_rounded,
    },
    {
      'text': 'Finalizing setup...',
      'icon': Icons.check_circle_outline_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();

    // Logo fade and scale animation
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _logoFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _logoScaleAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutBack),
      ),
    );

    // Logo pulse animation (continuous gentle breathing effect)
    _logoPulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _logoPulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _logoPulseController, curve: Curves.easeInOut),
    );

    // Progress animation
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    // Fade controller for elements
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Shimmer effect
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _shimmerAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );

    // Background animation
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(
      _backgroundController,
    );

    _startAnimations();
    _simulateLoading();
  }

  void _startAnimations() {
    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 400), () {
      _fadeController.forward();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      _progressController.forward();
    });
  }

  void _simulateLoading() async {
    for (int i = 0; i < loadingSteps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) {
        setState(() {
          currentStep = i;
        });
      }
    }

    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      final prefs = await SharedPreferences.getInstance();
      final hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              hasSeenOnboarding ? const HomeScreen() : const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _progressController.dispose();
    _fadeController.dispose();
    _shimmerController.dispose();
    _backgroundController.dispose();
    _logoPulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return CustomPaint(
            painter: ModernDiagonalPainter(
              animationValue: _backgroundAnimation.value,
            ),
            child: child,
          );
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Modern Logo Section
                FadeTransition(
                  opacity: _logoFadeAnimation,
                  child: ScaleTransition(
                    scale: _logoScaleAnimation,
                    child: Column(
                      children: [
                        // Premium Logo Container with custom image and pulse animation
                        AnimatedBuilder(
                          animation: _logoPulseAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _logoPulseAnimation.value,
                              child: Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius:
                                          50 * _logoPulseAnimation.value,
                                      spreadRadius:
                                          8 * _logoPulseAnimation.value,
                                      offset: const Offset(0, 15),
                                    ),
                                    BoxShadow(
                                      color: const Color(0xFFFFDD00)
                                          .withOpacity(
                                              0.4 * _logoPulseAnimation.value),
                                      blurRadius:
                                          70 * _logoPulseAnimation.value,
                                      spreadRadius:
                                          15 * _logoPulseAnimation.value,
                                      offset: const Offset(0, 20),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/logo.png',
                                    width: 200,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 0),

                        // Modern Typography with shimmer
                        AnimatedBuilder(
                          animation: _shimmerController,
                          builder: (context, child) {
                            return ShaderMask(
                              shaderCallback: (bounds) {
                                return LinearGradient(
                                  begin: Alignment(_shimmerAnimation.value, 0),
                                  end: Alignment(
                                      _shimmerAnimation.value + 0.5, 0),
                                  colors: const [
                                    Colors.white70,
                                    Colors.white,
                                    Colors.white70,
                                  ],
                                  stops: const [0.0, 0.5, 1.0],
                                ).createShader(bounds);
                              },
                              child: const CustomText(
                                'LINGUA LEARN',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 3,
                                  color: Colors.white,
                                  height: 1.2,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black38,
                                      offset: Offset(0, 3),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),

                        // Elegant tagline with better contrast
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const CustomText(
                              'Master Languages with Confidence',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 1.5,
                                shadows: [
                                  Shadow(
                                    color: Colors.black26,
                                    offset: Offset(0, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                // Language Indicators - Modern Minimal (4 languages)
                FadeTransition(
                  opacity: _fadeController,
                  child: Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 20,
                      runSpacing: 15,
                      children: [
                        _buildLanguageChip('JP', const Color(0xFFFF7300)),
                        _buildLanguageChip('MD', const Color(0xFFFFB600)),
                        _buildLanguageChip(
                            'FR', const Color.fromARGB(255, 0, 47, 255)),
                        _buildLanguageChip(
                            'SP', const Color.fromARGB(255, 41, 127, 10)),
                      ],
                    ),
                  ),
                ),

                const Spacer(flex: 3),

                // Modern Loading Section
                FadeTransition(
                  opacity: _fadeController,
                  child: Column(
                    children: [
                      // Loading status with icon
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.2),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: Container(
                          key: ValueKey(currentStep),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                loadingSteps[currentStep]['icon'],
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              CustomText(
                                loadingSteps[currentStep]['text'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black26,
                                      offset: Offset(0, 1),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Modern Progress Bar
                      Container(
                        width: double.infinity,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: AnimatedBuilder(
                          animation: _progressAnimation,
                          builder: (context, child) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Stack(
                                children: [
                                  FractionallySizedBox(
                                    alignment: Alignment.centerLeft,
                                    widthFactor: _progressAnimation.value,
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFFFFFFF),
                                            Color(0xFFFFF8E1),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Shimmer effect on progress bar
                                  Positioned.fill(
                                    child: AnimatedBuilder(
                                      animation: _shimmerAnimation,
                                      builder: (context, child) {
                                        return Transform.translate(
                                          offset: Offset(
                                            _shimmerAnimation.value * 200,
                                            0,
                                          ),
                                          child: Container(
                                            width: 100,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.transparent,
                                                  Colors.white.withOpacity(0.3),
                                                  Colors.transparent,
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Percentage indicator
                      AnimatedBuilder(
                        animation: _progressAnimation,
                        builder: (context, child) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: CustomText(
                              '${(_progressAnimation.value * 100).toInt()}%',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                                shadows: [
                                  Shadow(
                                    color: Colors.black26,
                                    offset: Offset(0, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // Branding footer
                FadeTransition(
                  opacity: _fadeController,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const CustomText(
                        'Powered by Advanced Learning Technology',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(0, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageChip(String text, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.25),
        border: Border.all(
          color: color.withOpacity(0.6),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: CustomText(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: color.withOpacity(0.8),
                offset: const Offset(0, 0),
                blurRadius: 8,
              ),
              const Shadow(
                color: Colors.black54,
                offset: Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
