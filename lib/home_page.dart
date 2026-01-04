import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'profile.dart';
import 'settings.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'about_us.dart';
import 'assessment_screen.dart';
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'japan_assessment.dart';
import 'mandarin_assessment.dart';
import 'french_assessment.dart';
import 'spanish_assessment.dart';
import 'exit_confirmation_dialog.dart';
import 'streak_manager.dart';
import 'package:lingua/custom_text.dart';

// ==================== LANGUAGE REMINDER WIDGET ====================

class _LanguageReminderWidget extends StatefulWidget {
  final VoidCallback onDismiss;

  const _LanguageReminderWidget({required this.onDismiss});

  @override
  State<_LanguageReminderWidget> createState() =>
      _LanguageReminderWidgetState();
}

class _LanguageReminderWidgetState extends State<_LanguageReminderWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 5000),
      vsync: this,
    );

    // Float down animation (0.0 to 0.15 of total duration)
    _slideAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: -100.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 15,
      ),
      // Settle (0.15 to 0.85 of total duration)
      TweenSequenceItem(
        tween: ConstantTween<double>(0.0),
        weight: 70,
      ),
      // Fade out doesn't affect position
      TweenSequenceItem(
        tween: ConstantTween<double>(0.0),
        weight: 15,
      ),
    ]).animate(_controller);

    // Fade animation
    _fadeAnimation = TweenSequence<double>([
      // Fade in during float down (0.0 to 0.15)
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 15,
      ),
      // Stay visible while settling (0.15 to 0.85)
      TweenSequenceItem(
        tween: ConstantTween<double>(1.0),
        weight: 70,
      ),
      // Fade out (0.85 to 1.0)
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 15,
      ),
    ]).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: MediaQuery.of(context).padding.top + 80 + _slideAnimation.value,
          left: 20,
          right: 20,
          child: Opacity(
            opacity: _fadeAnimation.value,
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
                      onPressed: widget.onDismiss,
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
    );
  }
}

// ==================== BACKGROUND PAINTER ====================

class ModernHomePainter extends CustomPainter {
  final double animationValue;

  const ModernHomePainter({this.animationValue = 0.0});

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
  bool shouldRepaint(ModernHomePainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

// ==================== HOME SCREEN ====================

class HomeScreen extends StatefulWidget {
  final bool showLanguageReminder;

  const HomeScreen({super.key, this.showLanguageReminder = false});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 2;
  late AnimationController _logoController;
  late AnimationController _cardController;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late List<Animation<double>> _letterAnimations;
  final String _logoText = "LINGUA LEARN";
  final LanguageState _languageState = LanguageState();
  final StreakManager _streakManager = StreakManager();
  OverlayEntry? _reminderOverlay;

  // EXIT CONFIRMATION METHOD
  Future<bool> _onWillPop() async {
    final shouldExit = await ExitConfirmationDialog.show(context);
    if (shouldExit) {
      SystemNavigator.pop();
    }
    return false;
  }

  @override
  void initState() {
    super.initState();

    // Reset language to default when HomeScreen is initialized
    _languageState.resetLanguage();

    // Initialize streak manager
    _initializeStreak();

    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _cardController = AnimationController(
      duration: const Duration(milliseconds: 1000),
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
    _cardController.forward();

    _languageState.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    // Show language reminder if flag is true
    if (widget.showLanguageReminder) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            _showLanguageReminder();
          }
        });
      });
    }
  }

  Future<void> _initializeStreak() async {
    await _streakManager.initialize();

    // Show celebration if streak continues OR if streak is broken
    if (_streakManager.showCelebration && mounted) {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          if (_streakManager.streakBroken) {
            // Show broken streak dialog with recovery option
            StreakCelebrationDialog.show(
              context,
              _streakManager.currentStreak,
              _streakManager.getMotivationalMessage(),
              isStreakBroken: true,
              brokenStreakCount: _streakManager.brokenStreakCount,
              remainingRecoveries: _streakManager.remainingRecoveries,
              streakManager: _streakManager,
              onRecover: () async {
                await _streakManager.recoverStreak();
                if (mounted) {
                  setState(() {});
                }
              },
            ).then((_) {
              _streakManager.dismissCelebration();
              if (mounted) {
                setState(() {});
              }
            });
          } else {
            // Show normal celebration dialog
            StreakCelebrationDialog.show(
              context,
              _streakManager.currentStreak,
              _streakManager.getMotivationalMessage(),
              streakManager: _streakManager,
            ).then((_) {
              _streakManager.dismissCelebration();
            });
          }
        }
      });
    }

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _reminderOverlay?.remove();
    _logoController.dispose();
    _cardController.dispose();
    _backgroundController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _showLanguageReminder() {
    final overlay = Overlay.of(context);

    _reminderOverlay = OverlayEntry(
      builder: (context) => _LanguageReminderWidget(
        onDismiss: () {
          _reminderOverlay?.remove();
          _reminderOverlay = null;
        },
      ),
    );

    overlay.insert(_reminderOverlay!);

    // Auto-dismiss after animation completes (float down + settle + fade out)
    Future.delayed(const Duration(milliseconds: 5500), () {
      if (_reminderOverlay != null && _reminderOverlay!.mounted) {
        _reminderOverlay?.remove();
        _reminderOverlay = null;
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

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        _navigateWithFade(context, const ProfileScreen());
        break;
      case 1:
        Widget assessmentScreen;
        switch (_languageState.selectedLanguage) {
          case 'Japanese':
            assessmentScreen =
                const JapaneseAssessmentScreen(selectedLanguage: 'Japanese');
            break;
          case 'Mandarin':
            assessmentScreen =
                const MandarinAssessmentScreen(selectedLanguage: 'Mandarin');
            break;
          case 'French':
            assessmentScreen =
                const FrenchAssessmentScreen(selectedLanguage: 'French');
            break;
          case 'Spanish':
            assessmentScreen =
                const SpanishAssessmentScreen(selectedLanguage: 'Spanish');
            break;
          default:
            assessmentScreen = AssessmentScreen(
                selectedLanguage: _languageState.selectedLanguage);
        }
        _navigateWithFade(context, assessmentScreen);
        break;
      case 2:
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
      case 'Japanese':
        _navigateWithFade(context, const JapaneseScreen());
        break;
      case 'Mandarin':
        _navigateWithFade(context, const MandarinScreen());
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

  Widget _buildStatsCard(
      String title, String value, IconData icon, Color color) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        final iconSize = (cardWidth * 0.15).clamp(20.0, 28.0);
        final valueSize = (cardWidth * 0.18).clamp(18.0, 24.0);
        final titleSize = (cardWidth * 0.09).clamp(10.0, 12.0);

        return Container(
          padding: EdgeInsets.all(cardWidth * 0.08),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(cardWidth * 0.06),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.15),
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: iconSize),
              ),
              SizedBox(height: cardWidth * 0.06),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: CustomText(
                  value,
                  style: TextStyle(
                    fontSize: valueSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: const [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: cardWidth * 0.02),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: CustomText(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleSize,
                    color: Colors.white.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                    shadows: const [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDashboardCard() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final padding = (screenWidth * 0.05).clamp(16.0, 24.0);
        final titleSize = (screenWidth * 0.05).clamp(18.0, 22.0);
        final textSize = (screenWidth * 0.035).clamp(12.0, 14.0);

        return FadeTransition(
          opacity: _cardController,
          child: Container(
            padding: EdgeInsets.all(padding),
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
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(padding * 0.4),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFB300).withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(Icons.lightbulb,
                          color: Colors.white, size: titleSize),
                    ),
                    SizedBox(width: padding * 0.5),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: CustomText(
                          'Daily Insights',
                          style: TextStyle(
                            fontSize: titleSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: const [
                              Shadow(
                                color: Colors.black26,
                                offset: Offset(0, 2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: padding * 0.8),
                _buildInsightItem(
                  Icons.tips_and_updates,
                  'Practice for 10 minutes daily to boost retention',
                  const Color(0xFFFFB300),
                  textSize,
                ),
                SizedBox(height: padding * 0.5),
                _buildInsightItem(
                  Icons.school,
                  'Complete 3 more lessons this week',
                  const Color(0xFF00BCD4),
                  textSize,
                ),
                SizedBox(height: padding * 0.5),
                _buildInsightItem(
                  Icons.trending_up,
                  'You\'re on a ${_streakManager.currentStreak}-day learning streak!',
                  const Color(0xFF4CAF50),
                  textSize,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInsightItem(
      IconData icon, String text, Color color, double textSize) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final iconSize = (textSize * 1.4).clamp(16.0, 20.0);

        return Container(
          padding: EdgeInsets.all(constraints.maxWidth * 0.03),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(constraints.maxWidth * 0.02),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: iconSize),
              ),
              SizedBox(width: constraints.maxWidth * 0.03),
              Expanded(
                child: CustomText(
                  text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: textSize,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    shadows: const [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // Responsive sizing
    final horizontalPadding = screenWidth * 0.05;
    final gridSpacing = screenWidth * 0.04;
    final crossAxisCount = screenWidth < 360 ? 2 : 2;
    final childAspectRatio = screenWidth < 360 ? 1.1 : 1.2;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: AnimatedBuilder(
          animation: _backgroundAnimation,
          builder: (context, child) {
            return CustomPaint(
              painter: ModernHomePainter(
                animationValue: _backgroundAnimation.value,
              ),
              child: child,
            );
          },
          child: Column(
            children: [
              SizedBox(height: topPadding),
              // Top row with logo and language dropdown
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
                          dropdownColor: const Color(0xFF1A237E),
                          icon: const Icon(Icons.arrow_drop_down,
                              color: Colors.white),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          onChanged: (String? newValue) {
                            if (newValue != null &&
                                newValue != _languageState.defaultLanguage) {
                              _onLanguageSelected(newValue);
                            }
                          },
                          items: LanguageState.availableLanguages
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              enabled:
                                  value != _languageState.defaultLanguage,
                              child: CustomText(
                                value,
                                style: TextStyle(
                                  color:
                                      value == _languageState.defaultLanguage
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
              SizedBox(height: screenHeight * 0.02),
              // DASHBOARD CONTENT
              Expanded(
                child: ListView(
                  padding:
                      EdgeInsets.symmetric(horizontal: horizontalPadding),
                  children: [
                    // Stats Grid
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: gridSpacing,
                      mainAxisSpacing: gridSpacing,
                      childAspectRatio: childAspectRatio,
                      children: [
                        _buildStatsCard('Lessons', '28', Icons.book,
                            const Color(0xFFFFB300)),
                        _buildStatsCard(
                            'Streak',
                            '${_streakManager.currentStreak}',
                            _streakManager.getStreakIcon(),
                            _streakManager.getStreakColor()),
                        _buildStatsCard('Progress', '65%', Icons.trending_up,
                            const Color(0xFF4CAF50)),
                        _buildStatsCard('Words', '342', Icons.translate,
                            const Color(0xFF00BCD4)),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    _buildDashboardCard(),
                    SizedBox(
                        height: screenHeight * 0.02 + bottomPadding + 80),
                  ],
                ),
              ),
              // Bottom Navigation
              EnhancedNavBar(
                selectedIndex: _selectedIndex,
                onItemTapped: _onItemTapped,
              ),
            ],
          ),
        ),
      ),
    );
  }
}