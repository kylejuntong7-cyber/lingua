import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'loading_screen.dart';
import 'main.dart';

class LottieSplashScreen extends StatefulWidget {
  const LottieSplashScreen({super.key});

  @override
  State<LottieSplashScreen> createState() => _LottieSplashScreenState();
}

class _LottieSplashScreenState extends State<LottieSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _setupSystemUI();
    _controller = AnimationController(vsync: this);

    // If animation is preloaded, set it up immediately
    if (preloadedSplashAnimation != null) {
      _onLottieLoaded(preloadedSplashAnimation!);
    }
  }

  void _setupSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  void _onLottieLoaded(LottieComposition composition) {
    if (!mounted) return;

    _controller
      ..duration = composition.duration
      ..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_hasNavigated && mounted) {
        _navigateToLoadingScreen();
      }
    });
  }

  Future<void> _navigateToLoadingScreen() async {
    if (_hasNavigated || !mounted) return;

    setState(() {
      _hasNavigated = true;
    });

    HapticFeedback.lightImpact();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoadingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox.expand(
        child: preloadedSplashAnimation != null
            ? Lottie(
                composition: preloadedSplashAnimation!,
                fit: BoxFit.fill,
                controller: _controller,
              )
            : Lottie.asset(
                'assets/animations/splash.json',
                fit: BoxFit.fill,
                controller: _controller,
                onLoaded: _onLottieLoaded,
                // Enable caching for faster subsequent loads
                options: LottieOptions(
                  enableMergePaths: true,
                ),
                // Use a cache key to enable caching
                frameRate: FrameRate.max,
              ),
      ),
    );
  }
}
