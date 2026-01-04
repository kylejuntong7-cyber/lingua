import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';
import 'package:lingua/custom_text.dart';

class DiagonalSplitPainter extends CustomPainter {
  final double animationValue;

  const DiagonalSplitPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Enhanced top gradient with more vibrant colors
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

    // Enhanced bottom gradient with richer blues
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

    // Create flowing diagonal split with curve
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
  bool shouldRepaint(DiagonalSplitPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  PageController pageController = PageController();
  int currentPage = 0;
  double pagePosition = 0.0;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _shimmerController;
  late AnimationController _backgroundController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _backgroundAnimation;

  final List<OnboardingData> onboardingData = [
    OnboardingData(
      title: "Welcome to\nLingua Learn",
      description:
          "Master multiple languages with our interactive and engaging learning platform designed for all skill levels.",
      icon: Icons.translate_rounded,
      color: const Color(0xFFFF7300),
      isLogo: true, // First page uses logo
    ),
    OnboardingData(
      title: "Learn at Your\nOwn Pace",
      description:
          "Personalized lessons that adapt to your learning style and schedule. Practice anytime, anywhere.",
      icon: Icons.schedule_rounded,
      color: const Color(0xFFFFB600),
      isLogo: false, // Subsequent pages use icons
    ),
    OnboardingData(
      title: "Track Your\nProgress",
      description:
          "Monitor your learning journey with detailed analytics and achievements to keep you motivated.",
      icon: Icons.trending_up_rounded,
      color: const Color(0xFFFFDD00),
      isLogo: false,
    ),
    OnboardingData(
      title: "Interactive\nExercises",
      description:
          "Engage with fun quizzes, speaking practice, and real-world scenarios to build confidence.",
      icon: Icons.quiz_rounded,
      color: const Color(0xFF0A4C72),
      isLogo: false,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    _shimmerAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );

    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(
      _backgroundController,
    );

    // Listen to page scroll position
    pageController.addListener(() {
      if (pageController.position.haveDimensions) {
        setState(() {
          pagePosition = pageController.page ?? 0.0;
        });
      }
    });

    _startAnimations();
  }

  void _startAnimations() {
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 50), () {
      if (mounted) _slideController.forward();
    });
  }

  void _restartAnimations() {
    _fadeController.reset();
    _slideController.reset();
    _startAnimations();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _shimmerController.dispose();
    _backgroundController.dispose();
    pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (currentPage < onboardingData.length - 1) {
      pageController.animateToPage(
        currentPage + 1,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToHome();
    }
  }

  void _skipToEnd() {
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return CustomPaint(
            painter: DiagonalSplitPainter(
              animationValue: _backgroundAnimation.value,
            ),
            child: child,
          );
        },
        child: SafeArea(
          child: Column(
            children: [
              // Premium Header with Logo PNG
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo with PNG Image
                    Row(
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                              BoxShadow(
                                color: const Color(0xFFFFDD00).withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/logo.png',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.white,
                                  child: const Icon(
                                    Icons.language,
                                    color: Color(0xFFFF7300),
                                    size: 24,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            CustomText(
                              'LINGUA',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 1.5,
                                height: 1.0,
                                shadows: [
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
                            SizedBox(height: 2),
                            CustomText(
                              'LEARN',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 1.5,
                                height: 1.0,
                                shadows: [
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
                    ),
                    // Skip Button with premium styling
                    if (currentPage < onboardingData.length - 1)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: TextButton(
                          onPressed: _skipToEnd,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            backgroundColor: Colors.black.withOpacity(0.25),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: const CustomText(
                            'Skip',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Page View
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                    _restartAnimations();
                  },
                  itemCount: onboardingData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Premium Logo PNG (Main Center - First Page) or Icon (Other Pages)
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: onboardingData[index].isLogo
                                  ? _buildLogoWidget(index)
                                  : _buildIconWidget(index),
                            ),
                          ),

                          const SizedBox(height: 60),

                          // Premium Title with shimmer
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: AnimatedBuilder(
                                animation: _shimmerController,
                                builder: (context, child) {
                                  return ShaderMask(
                                    shaderCallback: (bounds) {
                                      return LinearGradient(
                                        begin: Alignment(
                                            _shimmerAnimation.value, 0),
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
                                    child: CustomText(
                                      onboardingData[index].title,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        height: 1.2,
                                        letterSpacing: 1,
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
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Premium Description
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 18,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.3),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: CustomText(
                                  onboardingData[index].description,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    height: 1.6,
                                    fontWeight: FontWeight.w500,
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
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Premium Bottom Section
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 35),
                child: Column(
                  children: [
                    // Smooth Premium Page Indicators
                    SizedBox(
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          onboardingData.length,
                          (index) {
                            // Calculate distance from current page position
                            final distance = (pagePosition - index).abs();
                            final isActive = distance < 0.5;

                            // Smooth width interpolation
                            double width;
                            if (distance < 1.0) {
                              // Smooth transition between dots
                              width = 10.0 + (30.0 * (1.0 - distance));
                            } else {
                              width = 10.0;
                            }

                            // Smooth opacity interpolation
                            double opacity;
                            if (distance < 1.0) {
                              opacity = 0.4 + (0.6 * (1.0 - distance));
                            } else {
                              opacity = 0.4;
                            }

                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOut,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              width: width,
                              height: 10,
                              decoration: BoxDecoration(
                                gradient: isActive
                                    ? LinearGradient(
                                        colors: [
                                          Color(0xFFFFFFFF)
                                              .withOpacity(opacity),
                                          Color(0xFFFFF8E1)
                                              .withOpacity(opacity),
                                        ],
                                      )
                                    : null,
                                color: isActive
                                    ? null
                                    : Colors.white.withOpacity(opacity),
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: isActive
                                    ? [
                                        BoxShadow(
                                          color: Colors.white
                                              .withOpacity(0.5 * opacity),
                                          blurRadius: 12 * opacity,
                                          spreadRadius: 2 * opacity,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Premium Action Buttons
                    Row(
                      children: [
                        // Back Button with smooth entry
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOutCubic,
                          width: currentPage > 0
                              ? (MediaQuery.of(context).size.width - 80) / 2
                              : 0,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOut,
                            opacity: currentPage > 0 ? 1.0 : 0.0,
                            child: currentPage > 0
                                ? Container(
                                    height: 56,
                                    margin: const EdgeInsets.only(right: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.white.withOpacity(0.2),
                                          Colors.white.withOpacity(0.1),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.3),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          pageController.animateToPage(
                                            currentPage - 1,
                                            duration: const Duration(
                                                milliseconds: 600),
                                            curve: Curves.easeInOutCubic,
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(16),
                                        splashColor:
                                            Colors.white.withOpacity(0.2),
                                        highlightColor:
                                            Colors.white.withOpacity(0.1),
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(6),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.15),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.arrow_back_rounded,
                                                  color: Colors.white,
                                                  size: 18,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              const CustomText(
                                                'Back',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.3,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ),

                        // Next/Get Started Button
                        Expanded(
                          child: Container(
                            height: 56,
                            margin: EdgeInsets.only(
                              left: currentPage > 0 ? 10 : 0,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFFFFFFFF),
                                  Color(0xFFFFF8E1),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 6),
                                ),
                                BoxShadow(
                                  color:
                                      const Color(0xFFFFDD00).withOpacity(0.35),
                                  blurRadius: 30,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _nextPage,
                                borderRadius: BorderRadius.circular(16),
                                splashColor:
                                    const Color(0xFFFF7300).withOpacity(0.2),
                                highlightColor:
                                    const Color(0xFFFF7300).withOpacity(0.1),
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomText(
                                        currentPage == onboardingData.length - 1
                                            ? 'Get Started'
                                            : 'Next',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.5,
                                          color: Color(0xFFFF7300),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFF7300)
                                              .withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.arrow_forward_rounded,
                                          color: Color(0xFFFF7300),
                                          size: 18,
                                        ),
                                      ),
                                    ],
                                  ),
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
            ],
          ),
        ),
      ),
    );
  }

  // Build Logo Widget for First Page
  Widget _buildLogoWidget(int index) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 50,
            spreadRadius: 8,
            offset: const Offset(0, 20),
          ),
          BoxShadow(
            color: onboardingData[index].color.withOpacity(0.3),
            blurRadius: 80,
            spreadRadius: 15,
            offset: const Offset(0, 25),
          ),
        ],
      ),
      child: Image.asset(
        'assets/images/logo.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.language,
            color: Colors.white,
            size: 120,
          );
        },
      ),
    );
  }

  // Build Icon Widget for Other Pages
  Widget _buildIconWidget(int index) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white,
            Colors.white.withOpacity(0.95),
          ],
          stops: const [0.0, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 45,
            spreadRadius: 5,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: onboardingData[index].color.withOpacity(0.35),
            blurRadius: 70,
            spreadRadius: 12,
            offset: const Offset(0, 25),
          ),
          // Inner highlight
          BoxShadow(
            color: Colors.white.withOpacity(0.8),
            blurRadius: 20,
            spreadRadius: -5,
            offset: const Offset(0, -8),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              onboardingData[index].color.withOpacity(0.08),
              onboardingData[index].color.withOpacity(0.02),
            ],
          ),
        ),
        child: Center(
          child: Container(
            width: 105,
            height: 105,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  onboardingData[index].color,
                  onboardingData[index].color.withOpacity(0.8),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: onboardingData[index].color.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              onboardingData[index].icon,
              size: 56,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool isLogo;

  OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.isLogo = false,
  });
}
