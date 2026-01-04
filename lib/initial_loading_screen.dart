import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:lottie/lottie.dart';
import 'splash_screen.dart';
import 'main.dart';

class InitialLoadingScreen extends StatefulWidget {
  const InitialLoadingScreen({super.key});

  @override
  State<InitialLoadingScreen> createState() => _InitialLoadingScreenState();
}

class _InitialLoadingScreenState extends State<InitialLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late AnimationController _fadeOutController;
  late Animation<double> _fadeOutAnimation;
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.2, curve: Curves.easeInOut),
      ),
    );

    _fadeOutController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeOutAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeOutController,
        curve: Curves.easeInOut,
      ),
    );

    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Preload splash animation while showing loading screen (with caching)
    if (preloadedSplashAnimation == null) {
      try {
        preloadedSplashAnimation =
            await AssetLottie('assets/animations/splash.json').load();
        print('Splash animation preloaded successfully');
      } catch (e) {
        print('Failed to preload splash animation: $e');
      }
    } else {
      print('Using cached splash animation');
    }

    // Add a minimum display time for the loading animation
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      setState(() {
        _isReady = true;
      });

      // Start fade out animation
      await _fadeOutController.forward();

      // Navigate to splash screen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const LottieSplashScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: FadeTransition(
            opacity: _fadeOutAnimation,
            child: SizedBox(
              width: 80,
              height: 80,
              child: CustomPaint(
                painter: ColorfulLoadingPainter(_controller),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ColorfulLoadingPainter extends CustomPainter {
  final Animation<double> animation;

  ColorfulLoadingPainter(this.animation) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFF1E8B9A), // Teal
      const Color(0xFFD9A027), // Gold
      const Color(0xFFE15A2D), // Orange
      const Color(0xFF2E4A6B), // Navy
      const Color(0xFF7BA841), // Green
    ];

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 3;
    final progress = animation.value;

    for (int i = 0; i < 5; i++) {
      final angle = (i * 72 * math.pi / 180) + (progress * 2 * math.pi);
      final offsetX = math.cos(angle) * radius * 0.7;
      final offsetY = math.sin(angle) * radius * 0.7;

      // Smooth pulsating opacity
      final pulsePhase = (progress + (i * 0.2)) % 1.0;
      final opacity =
          0.3 + (math.sin(pulsePhase * 2 * math.pi) * 0.5 + 0.5) * 0.5;

      // Smooth size variation
      final sizeVariation =
          6 + (math.sin(pulsePhase * 2 * math.pi) * 0.5 + 0.5) * 3;

      final paint = Paint()
        ..color = colors[i].withOpacity(opacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(center.dx + offsetX, center.dy + offsetY),
        sizeVariation,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ColorfulLoadingPainter oldDelegate) => true;
}
