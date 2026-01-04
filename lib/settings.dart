import 'package:flutter/material.dart';
import 'home_page.dart';
import 'profile.dart';
import 'assessment_screen.dart';
import 'about_us.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'japan_assessment.dart';
import 'mandarin_assessment.dart';
import 'french_assessment.dart';
import 'spanish_assessment.dart';
import 'exit_confirmation_dialog.dart';
import 'local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lingua/custom_text.dart';

class SettingsPainter extends CustomPainter {
  final double animationValue;

  const SettingsPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Enhanced vibrant gradient background (Deep Blue to Bright Blue)
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          const Color.fromARGB(255, 17, 42, 112),
          const Color.fromARGB(255, 14, 68, 122),
          const Color.fromARGB(255, 3, 27, 168),
          const Color.fromARGB(255, 4, 103, 184),
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Abstract wave shapes
    final shapePaint1 = Paint()..color = Colors.white.withOpacity(0.08);
    final path1 = Path()
      ..moveTo(0, size.height * 0.3)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.25, size.width, size.height * 0.35)
      ..lineTo(size.width, size.height * 0.45)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.4, 0, size.height * 0.45)
      ..close();

    final shapePaint2 = Paint()..color = Colors.white.withOpacity(0.05);
    final path2 = Path()
      ..moveTo(0, size.height * 0.6)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.55, size.width, size.height * 0.65)
      ..lineTo(size.width, size.height * 0.75)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.7, 0, size.height * 0.75)
      ..close();

    canvas.drawPath(path1, shapePaint1);
    canvas.drawPath(path2, shapePaint2);

    // Animated geometric shapes
    final geometryPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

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
          geometryPaint);
      canvas.restore();
    }

    for (int i = 0; i < 4; i++) {
      final progress = (animationValue * 1.5 + i * 0.5) % 1.0;
      final x = size.width * (0.2 + i * 0.25);
      final y = size.height * (0.55 + progress * 0.35);
      final radius = 20.0 + (i % 3) * 12;
      canvas.drawCircle(Offset(x, y), radius, geometryPaint);
    }

    // Floating bubbles
    final bubblePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 10; i++) {
      final offset = (animationValue + i * 0.2) % 2.0;
      final pulse = (animationValue * 3 + i * 0.5) % 1.0;
      final scale = 1.0 + (pulse * 0.3);
      final x = (i % 4) * size.width * 0.3 + size.width * 0.05;
      final y = (i ~/ 4) * size.height * 0.25 + offset * 50;
      final radius = (25.0 + (i % 3) * 20) * scale;

      bubblePaint.shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.06),
          Colors.white.withOpacity(0.02),
          Colors.transparent
        ],
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      canvas.drawCircle(Offset(x, y), radius, bubblePaint);
    }

    // Sparkle effect
    final sparklePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final twinkle = ((animationValue * 4 + i * 0.3) % 1.0);
      final opacity = twinkle > 0.5 ? (1.0 - twinkle) * 2 : twinkle * 2;
      sparklePaint.color = Colors.white.withOpacity(opacity * 0.6);
      final x = (i * 37) % size.width.toInt();
      final y = (i * 53) % size.height.toInt();
      canvas.drawCircle(
          Offset(x.toDouble(), y.toDouble()), 2.0 + opacity * 2, sparklePaint);
    }

    // Glow effect
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withOpacity(0.15),
          Colors.white.withOpacity(0.08),
          Colors.transparent
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, size.height * 0.28, size.width, 80));

    final glowPath = Path()
      ..moveTo(0, size.height * 0.28)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.23, size.width, size.height * 0.33)
      ..lineTo(size.width, size.height * 0.37)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.32, 0, size.height * 0.37)
      ..close();

    canvas.drawPath(glowPath, glowPaint);
  }

  @override
  bool shouldRepaint(SettingsPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 4;
  bool _notificationsEnabled = true;
  bool _dailyReminder = true;
  bool _justAudio = false;
  final bool _showQRDialog = false;

  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _listController;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late List<Animation<double>> _letterAnimations;
  final LanguageState _languageState = LanguageState();
  final LocalNotificationService _notificationService =
      LocalNotificationService();

  // Track all active notifications
  final List<OverlayEntry> _activeOverlays = [];
  final List<AnimationController> _activeControllers = [];

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _checkNotificationStatus();

    _logoController =
        AnimationController(duration: const Duration(seconds: 2), vsync: this);

    _listController = AnimationController(
        duration: const Duration(milliseconds: 800), vsync: this);

    _backgroundController =
        AnimationController(duration: const Duration(seconds: 10), vsync: this)
          ..repeat();

    _backgroundAnimation =
        Tween<double>(begin: 0, end: 1).animate(_backgroundController);

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
            parent: _logoController,
            curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut)),
      );
    });

    _logoController.repeat(reverse: true);
    _listController.forward();

    _languageState.addListener(() {
      if (mounted) setState(() {});
    });
  }

  // Check actual notification status on app start
  Future<void> _checkNotificationStatus() async {
    final areEnabled = await _notificationService.areNotificationsEnabled();

    if (!areEnabled && _notificationsEnabled) {
      // System permissions were revoked
      setState(() {
        _notificationsEnabled = false;
        _dailyReminder = false;
      });
      await _saveSettings();
    } else if (areEnabled && _notificationsEnabled && _dailyReminder) {
      // Reschedule notifications if they should be active
      await _notificationService.scheduleRandomDailyNotifications(
        notificationsPerDay: 3,
        startHour: 9,
        endHour: 21,
      );

      // Debug: Check if notifications were scheduled
      final pending = await _notificationService.getPendingNotifications();
      print('Settings init - Pending notifications: ${pending.length}');
    }
  }

  // Load saved settings
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool('notifications_enabled') ?? true;
      _dailyReminder = prefs.getBool('daily_reminder') ?? true;
      _justAudio = prefs.getBool('just_audio') ?? false;
    });
  }

  // Save settings
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', _notificationsEnabled);
    await prefs.setBool('daily_reminder', _dailyReminder);
    await prefs.setBool('just_audio', _justAudio);
  }

  // Handle notification toggle
  Future<void> _handleNotificationToggle(bool value) async {
    if (value) {
      // Turning ON notifications
      final areEnabled = await _notificationService.areNotificationsEnabled();

      if (!areEnabled) {
        // Request permissions
        await _notificationService.initialize();

        // Check again after requesting
        final nowEnabled = await _notificationService.areNotificationsEnabled();

        if (nowEnabled) {
          setState(() {
            _notificationsEnabled = true;
          });
          await _saveSettings();

          _showSnackBar(
            '🔔 Notifications enabled',
            'You can now enable daily reminders',
            Colors.green,
          );
        } else {
          setState(() {
            _notificationsEnabled = false;
            _dailyReminder = false;
          });
          await _saveSettings();

          _showSnackBar(
            '⚠️ Permission denied',
            'Please enable notifications in your device settings',
            Colors.orange,
          );
        }
      } else {
        setState(() {
          _notificationsEnabled = true;
        });
        await _saveSettings();

        _showSnackBar(
          '🔔 Notifications enabled',
          'You can now enable daily reminders',
          Colors.green,
        );
      }
    } else {
      // Turning OFF notifications - also disable daily reminders
      setState(() {
        _notificationsEnabled = false;
        _dailyReminder = false;
      });
      await _saveSettings();

      // Cancel all scheduled notifications
      await _notificationService.cancelAllNotifications();

      _showSnackBar(
        '🔕 Notifications disabled',
        'All notifications and reminders have been turned off',
        Colors.grey,
      );
    }
  }

  // Handle daily reminder toggle
  Future<void> _handleDailyReminderToggle(bool value) async {
    if (!_notificationsEnabled && value) {
      // Don't allow enabling daily reminder if notifications are disabled
      _showSnackBar(
        '⚠️ Enable notifications first',
        'Please turn on notifications to use daily reminders',
        Colors.orange,
      );
      return;
    }

    setState(() {
      _dailyReminder = value;
    });

    await _saveSettings();

    if (value) {
      // Schedule daily notifications (3 per day, 9 AM - 9 PM)
      await _notificationService.scheduleRandomDailyNotifications(
        notificationsPerDay: 3,
        startHour: 9,
        endHour: 21,
      );

      // Debug: Verify scheduled notifications
      final pending = await _notificationService.getPendingNotifications();
      print(
          'Daily reminders enabled - Pending notifications: ${pending.length}');

      _showSnackBar(
        '⏰ Daily reminders scheduled',
        'You\'ll receive ${pending.length} reminders over the next 7 days',
        Colors.blue,
      );
    } else {
      // Cancel all scheduled notifications
      await _notificationService.cancelAllNotifications();

      _showSnackBar(
        '⏰ Daily reminders disabled',
        'Scheduled reminders have been cancelled',
        Colors.grey,
      );
    }
  }

  // Enhanced show custom snackbar with smooth float animations and overlapping effect
  void _showSnackBar(String title, String message, Color color) {
    // Create an overlay entry for custom animation
    final overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    final animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOutCubic,
    ));

    final fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    ));

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 16,
        left: 16,
        right: 16,
        child: SlideTransition(
          position: slideAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        color == Colors.green
                            ? Icons.check_circle
                            : color == Colors.orange
                                ? Icons.warning
                                : color == Colors.blue
                                    ? Icons.info
                                    : Icons.notifications,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          CustomText(
                            message,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // Track this notification
    _activeOverlays.add(overlayEntry);
    _activeControllers.add(animationController);

    overlayState.insert(overlayEntry);
    animationController.forward();

    // Auto dismiss after 1 second with reverse animation
    Future.delayed(const Duration(seconds: 1), () async {
      if (mounted && _activeOverlays.contains(overlayEntry)) {
        await animationController.reverse();
        if (_activeOverlays.contains(overlayEntry)) {
          overlayEntry.remove();
          _activeOverlays.remove(overlayEntry);
          _activeControllers.remove(animationController);
          animationController.dispose();
        }
      }
    });
  }

  // Helper method to dismiss all notifications
  void _dismissAllNotifications() {
    for (var overlay in _activeOverlays) {
      overlay.remove();
    }
    for (var controller in _activeControllers) {
      controller.dispose();
    }
    _activeOverlays.clear();
    _activeControllers.clear();
  }

  @override
  void dispose() {
    _dismissAllNotifications(); // Clean up all active notifications
    _logoController.dispose();
    _listController.dispose();
    _backgroundController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _showQRCodeDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (BuildContext buildContext, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return Center(
          child: Material(
            type: MaterialType.transparency,
            child: ScaleTransition(
              scale: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutBack,
              ),
              child: FadeTransition(
                opacity: animation,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.95),
                        Colors.white.withOpacity(0.9)
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const CustomText(
                            'Scan QR Code',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close,
                                color: Color(0xFF1A237E)),
                            onPressed: () => Navigator.pop(buildContext),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: const Color(0xFFFFB300), width: 2),
                        ),
                        child: Image.asset(
                          'assets/images/QR.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 250,
                              height: 250,
                              color: Colors.grey[300],
                              child: const Icon(Icons.qr_code_2,
                                  size: 100, color: Colors.grey),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomText(
                        '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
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
        Widget targetScreen;
        switch (_languageState.selectedLanguage) {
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
        // Already on Settings screen
        break;
    }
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
                        ..color = const Color.fromARGB(255, 2, 8, 20)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Very deep shadow - nearly black blue
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 5, 15, 40)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Deep shadow layer - very dark blue
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 8, 20, 56)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Mid shadow layer - dark blue
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 10, 34, 80)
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
                        ..color = const Color.fromARGB(255, 2, 20, 80)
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
                        ..color = const Color.fromARGB(255, 3, 60, 120),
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
                            color: Color(0xFF64B5F6),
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

  Widget _buildSettingCard({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.white.withOpacity(0.15),
          Colors.white.withOpacity(0.05)
        ]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onChanged(!value),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.1)
                    ]),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      CustomText(subtitle,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 12)),
                    ],
                  ),
                ),
                Switch(
                    value: value,
                    onChanged: onChanged,
                    activeTrackColor: const Color(0xFFFFB300).withOpacity(0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Test Notification Section Widget
  Widget _buildNotificationTestSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.white.withOpacity(0.1),
          Colors.white.withOpacity(0.05)
        ]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9C27B0), Color(0xFF7B1FA2)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.science, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              const CustomText(
                'Test Notifications',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomText(
            'Test your notification settings to ensure everything is working correctly.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          // Test Instant Notification Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                if (!_notificationsEnabled) {
                  _showSnackBar(
                    '⚠️ Notifications disabled',
                    'Please enable notifications first',
                    Colors.orange,
                  );
                  return;
                }

                final randomMessage = _notificationService.getRandomMessage();

                await _notificationService.showNotification(
                  id: 0,
                  title: randomMessage['title']!,
                  body: randomMessage['body']!,
                );

                _showSnackBar(
                  '✅ Test notification sent',
                  'Check your notification tray',
                  Colors.green,
                );
              },
              icon: const Icon(Icons.notifications_active, size: 20),
              label: const CustomText(
                'Send Test Notification',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFB300),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Schedule Daily Reminders Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                if (!_notificationsEnabled) {
                  _showSnackBar(
                    '⚠️ Notifications disabled',
                    'Please enable notifications first',
                    Colors.orange,
                  );
                  return;
                }

                await _notificationService.scheduleRandomDailyNotifications(
                  notificationsPerDay: 3,
                  startHour: 9,
                  endHour: 21,
                );

                final pending =
                    await _notificationService.getPendingNotifications();

                _showSnackBar(
                  '📅 Reminders scheduled',
                  '${pending.length} notifications scheduled over 7 days',
                  Colors.blue,
                );

                // Also update the daily reminder toggle
                setState(() {
                  _dailyReminder = true;
                });
                await _saveSettings();
              },
              icon: const Icon(Icons.schedule, size: 20),
              label: const CustomText(
                'Schedule Test Reminders',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00BCD4),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // View Scheduled Notifications Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                final pending =
                    await _notificationService.getPendingNotifications();

                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: const Color(0xFF1A237E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.list_alt,
                              color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        const CustomText(
                          'Scheduled Notifications',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ],
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          'You have ${pending.length} notification${pending.length != 1 ? 's' : ''} scheduled.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                        if (pending.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Container(
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount:
                                  pending.length > 5 ? 5 : pending.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.notifications_outlined,
                                        color: const Color(0xFFFFB300),
                                        size: 18,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: CustomText(
                                          'Notification ID: ${pending[index].id}',
                                          style: TextStyle(
                                            color:
                                                Colors.white.withOpacity(0.8),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          if (pending.length > 5)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: CustomText(
                                '...and ${pending.length - 5} more',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const CustomText(
                          'Close',
                          style: TextStyle(color: Color(0xFFFFB300)),
                        ),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.list_alt, size: 20),
              label: const CustomText(
                'View Scheduled Notifications',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side:
                    BorderSide(color: Colors.white.withOpacity(0.3), width: 2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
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
              painter:
                  SettingsPainter(animationValue: _backgroundAnimation.value),
              child: child,
            );
          },
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildAnimatedLogo()),
                const SizedBox(height: 30),
                Expanded(
                  child: FadeTransition(
                    opacity: _listController,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        // App Settings Header
                        Container(
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Colors.white.withOpacity(0.15),
                              Colors.white.withOpacity(0.05)
                            ]),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(colors: [
                                    Color(0xFFFFB300),
                                    Color(0xFFFF6F00)
                                  ]),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.settings,
                                    color: Colors.white, size: 28),
                              ),
                              const SizedBox(width: 16),
                              const CustomText('App Settings',
                                  style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white)),
                            ],
                          ),
                        ),

                        // Notification Settings
                        _buildSettingCard(
                          title: "Notifications",
                          subtitle: "Receive app notifications",
                          value: _notificationsEnabled,
                          onChanged: _handleNotificationToggle,
                          icon: Icons.notifications,
                          color: const Color(0xFFE91E63),
                        ),
                        _buildSettingCard(
                          title: "Daily Reminder",
                          subtitle:
                              "Get reminded to practice daily (3x per day)",
                          value: _dailyReminder,
                          onChanged: _handleDailyReminderToggle,
                          icon: Icons.alarm,
                          color: const Color(0xFFFFB300),
                        ),
                        _buildSettingCard(
                          title: "Audio",
                          subtitle: "Turn on audio while learning",
                          value: _justAudio,
                          onChanged: (val) async {
                            setState(() => _justAudio = val);
                            await _saveSettings();
                            _showSnackBar(
                              val ? '🔊 Audio enabled' : '🔇 Audio disabled',
                              val
                                  ? 'Audio will play during lessons'
                                  : 'Audio has been muted',
                              val ? Colors.green : Colors.grey,
                            );
                          },
                          icon: Icons.headphones,
                          color: const Color(0xFF4CAF50),
                        ),

                        const SizedBox(height: 24),

                        // Test Notifications Section
                        _buildNotificationTestSection(),

                        const SizedBox(height: 24),

                        // QR Code Section
                        Container(
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Colors.white.withOpacity(0.2),
                              Colors.white.withOpacity(0.1)
                            ]),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _showQRCodeDialog,
                              borderRadius: BorderRadius.circular(20),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.qr_code,
                                          color: Color(0xFFFFB300), size: 24),
                                      const SizedBox(width: 12),
                                      const CustomText('Scan to Connect',
                                          style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white)),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFFFB300)
                                              .withOpacity(0.3),
                                          blurRadius: 20,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        'assets/images/QR.png',
                                        width: 200,
                                        fit: BoxFit.contain,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Container(
                                            width: 200,
                                            height: 200,
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.qr_code_2,
                                                size: 80, color: Colors.grey),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.touch_app,
                                          color: Colors.white.withOpacity(0.7),
                                          size: 16),
                                      const SizedBox(width: 8),
                                      CustomText(
                                        'Tap to enlarge',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                          fontSize: 13,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // App Version Info
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              const Color(0xFFE91E63).withOpacity(0.2),
                              const Color(0xFFE91E63).withOpacity(0.05)
                            ]),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color:
                                    const Color(0xFFE91E63).withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.info_outline,
                                  color: Color(0xFFE91E63), size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomText(
                                    'Version 1.0.0 • Made with Flutter',
                                    style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 13)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                EnhancedNavBar(
                    selectedIndex: _selectedIndex, onItemTapped: _onItemTapped),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
