import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math' as math;

/// Manages user streaks and provides animated celebration UI
class StreakManager extends ChangeNotifier {
  static const String _streakKey = 'user_streak_data';
  static const String _lastLoginKey = 'last_login_date';
  static const String _totalDaysKey = 'total_active_days';
  static const String _recoveryCountKey = 'recovery_count';
  static const String _recoveryMonthKey = 'recovery_month';
  static const String _brokenStreakKey = 'broken_streak_count';

  int _currentStreak = 0;
  int _longestStreak = 0;
  int _totalActiveDays = 0;
  DateTime? _lastLoginDate;
  bool _showCelebration = false;
  bool _streakBroken = false;
  int _brokenStreakCount = 0;
  int _recoveryCount = 0;
  DateTime? _lastRecoveryReset;
  String _recoveryMonth = '';

  int get currentStreak => _currentStreak;
  int get longestStreak => _longestStreak;
  int get totalActiveDays => _totalActiveDays;
  bool get showCelebration => _showCelebration;
  bool get streakBroken => _streakBroken;
  int get brokenStreakCount => _brokenStreakCount;
  int get recoveryCount => _recoveryCount;
  int get remainingRecoveries => 3 - _recoveryCount;

  /// Initialize streak data from storage
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();

    // Load streak data
    final streakData = prefs.getString(_streakKey);
    if (streakData != null) {
      final data = json.decode(streakData);
      _currentStreak = data['current'] ?? 0;
      _longestStreak = data['longest'] ?? 0;
    }

    // Load last login date
    final lastLogin = prefs.getString(_lastLoginKey);
    if (lastLogin != null) {
      _lastLoginDate = DateTime.parse(lastLogin);
    }

    // Load total active days
    _totalActiveDays = prefs.getInt(_totalDaysKey) ?? 0;

    // Load broken streak count
    _brokenStreakCount = prefs.getInt(_brokenStreakKey) ?? 0;

    // Load recovery data
    _recoveryCount = prefs.getInt(_recoveryCountKey) ?? 0;
    _recoveryMonth = prefs.getString(_recoveryMonthKey) ?? '';

    // Load last recovery reset date
    final lastResetStr = prefs.getString('last_recovery_reset');
    if (lastResetStr != null) {
      _lastRecoveryReset = DateTime.parse(lastResetStr);
    }

    // Check if 30 days have passed since last reset
    final now = DateTime.now();
    if (_lastRecoveryReset != null) {
      final daysSinceReset = now.difference(_lastRecoveryReset!).inDays;
      if (daysSinceReset >= 30) {
        _recoveryCount = 0;
        _lastRecoveryReset = now;
        await prefs.setInt(_recoveryCountKey, 0);
        await prefs.setString('last_recovery_reset', now.toIso8601String());
      }
    } else {
      // First time, set the reset date
      _lastRecoveryReset = now;
      await prefs.setString('last_recovery_reset', now.toIso8601String());
    }

    // Check and update streak
    await checkAndUpdateStreak();

    notifyListeners();
  }

  /// Check if user logged in today and update streak accordingly
  Future<void> checkAndUpdateStreak() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (_lastLoginDate == null) {
      // First time user
      _currentStreak = 1;
      _longestStreak = 1;
      _totalActiveDays = 1;
      _showCelebration = true;
      _streakBroken = false;
      await _saveData(today);
      return;
    }

    final lastLogin = DateTime(
      _lastLoginDate!.year,
      _lastLoginDate!.month,
      _lastLoginDate!.day,
    );

    final difference = today.difference(lastLogin).inDays;

    if (difference == 0) {
      // Already logged in today, no change
      _streakBroken = false;
      return;
    } else if (difference == 1) {
      // Consecutive day - increment streak
      _currentStreak++;
      _totalActiveDays++;
      _showCelebration = true;
      _streakBroken = false;

      if (_currentStreak > _longestStreak) {
        _longestStreak = _currentStreak;
      }

      await _saveData(today);
    } else {
      // Streak broken - save the count and show recovery option
      _brokenStreakCount = _currentStreak;
      _currentStreak = 0;
      _streakBroken = true;
      _showCelebration = true; // Show the broken streak dialog

      await _saveData(today);
    }

    notifyListeners();
  }

  /// Recover the broken streak
  Future<void> recoverStreak() async {
    if (_recoveryCount >= 3) return;

    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Restore the streak
    _currentStreak = _brokenStreakCount;
    _recoveryCount++;
    _streakBroken = false;
    _totalActiveDays++;

    await prefs.setInt(_recoveryCountKey, _recoveryCount);

    // Update last recovery reset date if not set
    if (_lastRecoveryReset == null) {
      _lastRecoveryReset = now;
      await prefs.setString('last_recovery_reset', now.toIso8601String());
    }

    await _saveData(today);

    notifyListeners();
  }

  /// Save streak data to storage
  Future<void> _saveData(DateTime loginDate) async {
    final prefs = await SharedPreferences.getInstance();

    final streakData = json.encode({
      'current': _currentStreak,
      'longest': _longestStreak,
    });

    await prefs.setString(_streakKey, streakData);
    await prefs.setString(_lastLoginKey, loginDate.toIso8601String());
    await prefs.setInt(_totalDaysKey, _totalActiveDays);
    await prefs.setInt(_brokenStreakKey, _brokenStreakCount);
  }

  /// Mark celebration as shown
  void dismissCelebration() {
    _showCelebration = false;
    notifyListeners();
  }

  // ========== DYNAMIC EVOLUTION METHODS ==========

  /// Get progressive intensity level (0.0 to 1.0) within current tier
  double getProgressIntensity() {
    if (_currentStreak >= 365) return 1.0;
    if (_currentStreak >= 100) {
      return (_currentStreak - 100) / 265.0; // 100→365
    }
    if (_currentStreak >= 50) {
      return (_currentStreak - 50) / 50.0; // 50→100
    }
    if (_currentStreak >= 30) {
      return (_currentStreak - 30) / 20.0; // 30→50
    }
    if (_currentStreak >= 14) {
      return (_currentStreak - 14) / 16.0; // 14→30
    }
    if (_currentStreak >= 7) {
      return (_currentStreak - 7) / 7.0; // 7→14
    }
    if (_currentStreak >= 3) {
      return (_currentStreak - 3) / 4.0; // 3→7
    }
    return _currentStreak / 3.0; // 0→3
  }

  /// Get evolving icon that changes within the same tier
  IconData getEvolvingStreakIcon() {
    final intensity = getProgressIntensity();

    if (_currentStreak >= 365) {
      return Icons.emoji_events; // Max level
    } else if (_currentStreak >= 100) {
      // Evolve within 100-365 range: military → trophy
      if (intensity > 0.75) return Icons.emoji_events;
      if (intensity > 0.5) return Icons.workspace_premium;
      if (intensity > 0.25) return Icons.stars;
      return Icons.military_tech;
    } else if (_currentStreak >= 50) {
      // Evolve within 50-100 range: stars → premium
      if (intensity > 0.66) return Icons.military_tech;
      if (intensity > 0.33) return Icons.workspace_premium;
      return Icons.stars;
    } else if (_currentStreak >= 30) {
      // Evolve within 30-50 range: fire variations
      if (intensity > 0.75) return Icons.stars;
      if (intensity > 0.5) return Icons.whatshot;
      if (intensity > 0.25) return Icons.local_fire_department;
      return Icons.whatshot;
    } else if (_currentStreak >= 14) {
      // 14-30: fire getting stronger
      if (intensity > 0.66) return Icons.whatshot;
      if (intensity > 0.33) return Icons.local_fire_department;
      return Icons.local_fire_department;
    } else if (_currentStreak >= 7) {
      // 7-14: building fire
      if (intensity > 0.5) return Icons.local_fire_department;
      return Icons.local_fire_department;
    } else if (_currentStreak >= 3) {
      // 3-7: small flame
      return Icons.local_fire_department;
    } else {
      // 1-3: spark
      return Icons.local_fire_department;
    }
  }

  /// Get evolving color that intensifies within tier (darker = more intense)
  Color getEvolvingStreakColor() {
    final intensity = getProgressIntensity();

    if (_currentStreak >= 365) {
      // Purple deepening
      return Color.lerp(Color(0xFF9C27B0), Color(0xFF6A1B9A), intensity)!;
    } else if (_currentStreak >= 100) {
      // Pink to deep pink/purple
      return Color.lerp(Color(0xFFE91E63), Color(0xFF9C27B0), intensity)!;
    } else if (_currentStreak >= 50) {
      // Deep orange to pink
      return Color.lerp(Color(0xFFBF360C), Color(0xFFE91E63), intensity)!;
    } else if (_currentStreak >= 30) {
      // Orange to deep orange
      return Color.lerp(Color(0xFFD84315), Color(0xFFBF360C), intensity)!;
    } else if (_currentStreak >= 14) {
      // Bright orange to orange
      return Color.lerp(Color(0xFFE65100), Color(0xFFD84315), intensity)!;
    } else if (_currentStreak >= 7) {
      // Yellow-orange to bright orange
      return Color.lerp(Color(0xFFFF6F00), Color(0xFFE65100), intensity)!;
    } else if (_currentStreak >= 3) {
      // Amber to yellow-orange
      return Color.lerp(Color(0xFFFF9800), Color(0xFFFF6F00), intensity)!;
    } else {
      // Gold to amber
      return Color.lerp(Color(0xFFFFD700), Color(0xFFFF9800), intensity)!;
    }
  }

  /// Get evolving streak title with sub-tiers
  String getEvolvingStreakTitle() {
    final intensity = getProgressIntensity();

    if (_currentStreak >= 365) {
      return "Eternal Champion";
    } else if (_currentStreak >= 100) {
      if (intensity > 0.75) return "Legendary Master";
      if (intensity > 0.5) return "Elite Century";
      if (intensity > 0.25) return "Century Hero";
      return "Century Master";
    } else if (_currentStreak >= 50) {
      if (intensity > 0.66) return "Unstoppable Legend";
      if (intensity > 0.33) return "Rising Legend";
      return "Streak Legend";
    } else if (_currentStreak >= 30) {
      if (intensity > 0.75) return "Elite Warrior";
      if (intensity > 0.5) return "Fierce Warrior";
      if (intensity > 0.25) return "Dedicated Warrior";
      return "Month Warrior";
    } else if (_currentStreak >= 14) {
      if (intensity > 0.66) return "Committed Hero";
      if (intensity > 0.33) return "Strong Hero";
      return "Two Week Hero";
    } else if (_currentStreak >= 7) {
      if (intensity > 0.5) return "Week Champion";
      return "Week Warrior";
    } else if (_currentStreak >= 3) {
      if (intensity > 0.66) return "Momentum Builder";
      if (intensity > 0.33) return "Streak Keeper";
      return "Streak Starter";
    } else {
      if (_currentStreak == 2) return "Returner";
      return "Beginner";
    }
  }

  /// Get particle count based on streak (for visual effects)
  int getParticleCount() {
    if (_currentStreak >= 365) return 30;
    if (_currentStreak >= 100) return 25;
    if (_currentStreak >= 50) return 20;
    if (_currentStreak >= 30) return 15;
    if (_currentStreak >= 14) return 12;
    if (_currentStreak >= 7) return 8;
    if (_currentStreak >= 3) return 5;
    return 3;
  }

  /// Get glow intensity multiplier
  double getGlowIntensity() {
    final baseIntensity = getProgressIntensity();
    if (_currentStreak >= 365) return 1.0;
    if (_currentStreak >= 100) return 0.75 + (baseIntensity * 0.25);
    if (_currentStreak >= 50) return 0.6 + (baseIntensity * 0.15);
    if (_currentStreak >= 30) return 0.5 + (baseIntensity * 0.1);
    if (_currentStreak >= 14) return 0.4 + (baseIntensity * 0.1);
    if (_currentStreak >= 7) return 0.3 + (baseIntensity * 0.1);
    return 0.2 + (baseIntensity * 0.1);
  }

  /// Get gradient colors based on streak level with intensity
  List<Color> getStreakGradientColors() {
    final intensity = getProgressIntensity();

    if (_currentStreak >= 365) {
      final baseColors = [const Color(0xFF9C27B0), const Color(0xFFBA68C8)];
      final deepColors = [const Color(0xFF6A1B9A), const Color(0xFF9C27B0)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 100) {
      final baseColors = [const Color(0xFFE91E63), const Color(0xFFF48FB1)];
      final deepColors = [const Color(0xFF9C27B0), const Color(0xFFE91E63)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 50) {
      final baseColors = [const Color(0xFFBF360C), const Color(0xFFFF5722)];
      final deepColors = [const Color(0xFF880E4F), const Color(0xFFE91E63)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 30) {
      final baseColors = [const Color(0xFFD84315), const Color(0xFFFF6F00)];
      final deepColors = [const Color(0xFFBF360C), const Color(0xFFD84315)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 14) {
      final baseColors = [const Color(0xFFE65100), const Color(0xFFFF9800)];
      final deepColors = [const Color(0xFFD84315), const Color(0xFFFF6F00)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 7) {
      final baseColors = [const Color(0xFFFF6F00), const Color(0xFFFFB300)];
      final deepColors = [const Color(0xFFE65100), const Color(0xFFFF9800)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else if (_currentStreak >= 3) {
      final baseColors = [const Color(0xFFFF9800), const Color(0xFFFFD54F)];
      final deepColors = [const Color(0xFFFF6F00), const Color(0xFFFFB300)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    } else {
      final baseColors = [const Color(0xFFFFD700), const Color(0xFFFFE082)];
      final deepColors = [const Color(0xFFFF9800), const Color(0xFFFFD54F)];
      return [
        Color.lerp(baseColors[0], deepColors[0], intensity)!,
        Color.lerp(baseColors[1], deepColors[1], intensity)!,
      ];
    }
  }

  // ========== END DYNAMIC EVOLUTION METHODS ==========

  /// Get motivational message based on streak
  String getMotivationalMessage() {
    final random = math.Random();

    if (_currentStreak == 1) {
      final messages = [
        "Welcome! Start your learning journey today! 🌟",
        "Day 1! Every expert was once a beginner! 🎯",
        "First step taken! Great things await! ✨",
        "Your journey begins now! Let's go! 🚀",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 365) {
      final messages = [
        "Full year! You're a true champion! 👑",
        "365 days! Your dedication is legendary! 🏆",
        "One year streak! Absolutely phenomenal! 🌟",
        "A full year! You've mastered consistency! ⭐",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 100) {
      final messages = [
        "100+ days! You're absolutely unstoppable! 👑",
        "Century club! Your dedication is inspiring! 🏆",
        "Triple digits! Keep soaring high! 🌟",
        "$_currentStreak days and counting! You're a legend! ⭐",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 50) {
      final messages = [
        "$_currentStreak days strong! You're crushing it! 💎",
        "Over 50 days! Your commitment shines! ✨",
        "$_currentStreak-day streak! Nothing can stop you! 🔥",
        "$_currentStreak days of excellence! Keep blazing! 🌟",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 30) {
      final messages = [
        "$_currentStreak-day streak! You're a master! 🏆",
        "Over a month strong! Absolutely legendary! 👑",
        "$_currentStreak days! Your progress is incredible! 💪",
        "$_currentStreak-day champion! Keep the fire burning! 🔥",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 21) {
      final messages = [
        "$_currentStreak days! You've built a solid habit! 🌟",
        "$_currentStreak-day streak! Excellence is your norm! 🧠",
        "Over 3 weeks! You're unstoppable! 💫",
        "$_currentStreak consecutive days! Incredible! ⭐",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 14) {
      final messages = [
        "$_currentStreak days! You're making it look easy! 💪",
        "$_currentStreak-day streak! Consistency is key! 🔑",
        "Over 2 weeks! Keep pushing forward! 🚀",
        "$_currentStreak days achieved! Your dedication shows! ✨",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 7) {
      final messages = [
        "$_currentStreak-day streak! You're on fire! 🔥",
        "Over a week strong! Momentum building! 🌟",
        "$_currentStreak consecutive days! Amazing! 💫",
        "$_currentStreak days! You're creating magic! ✨",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 5) {
      final messages = [
        "$_currentStreak days in! The habit is forming! 🌱",
        "$_currentStreak-day streak! You're getting stronger! 💪",
        "$_currentStreak consecutive days! Keep the momentum! 🚀",
        "Day $_currentStreak! Almost a full week! 🔥",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak >= 3) {
      final messages = [
        "$_currentStreak days! Great momentum building! 🚀",
        "$_currentStreak in a row! You're doing amazing! ⭐",
        "Day $_currentStreak! Consistency is forming! 💪",
        "$_currentStreak-day streak! Keep it going! 🔥",
      ];
      return messages[random.nextInt(messages.length)];
    } else if (_currentStreak == 2) {
      final messages = [
        "Day 2! You came back! That's dedication! 💪",
        "Two days! The streak begins! 🌟",
        "Second day! You're building momentum! 🚀",
        "Day 2! Consistency is everything! ✨",
      ];
      return messages[random.nextInt(messages.length)];
    } else {
      return "Keep going! Every day counts! ✨";
    }
  }

  /// Get streak milestone info
  StreakMilestone? getNextMilestone() {
    const milestones = [3, 7, 14, 21, 30, 50, 100, 365];

    for (final milestone in milestones) {
      if (_currentStreak < milestone) {
        return StreakMilestone(
          days: milestone,
          daysRemaining: milestone - _currentStreak,
        );
      }
    }

    return null;
  }

  /// Get streak icon based on current streak (uses evolving system)
  IconData getStreakIcon() => getEvolvingStreakIcon();

  /// Get streak icon color based on current streak (uses evolving system)
  Color getStreakColor() => getEvolvingStreakColor();

  /// Get streak title based on current streak (uses evolving system)
  String getStreakTitle() => getEvolvingStreakTitle();
}

/// Represents a streak milestone
class StreakMilestone {
  final int days;
  final int daysRemaining;

  StreakMilestone({required this.days, required this.daysRemaining});
}

/// Animated celebration widget for streak achievements
class StreakCelebrationDialog extends StatefulWidget {
  final int streakDays;
  final String message;
  final VoidCallback onDismiss;
  final bool isStreakBroken;
  final int brokenStreakCount;
  final int remainingRecoveries;
  final VoidCallback? onRecover;
  final StreakManager? streakManager;

  const StreakCelebrationDialog({
    super.key,
    required this.streakDays,
    required this.message,
    required this.onDismiss,
    this.isStreakBroken = false,
    this.brokenStreakCount = 0,
    this.remainingRecoveries = 3,
    this.onRecover,
    this.streakManager,
  });

  static Future<void> show(
    BuildContext context,
    int streakDays,
    String message, {
    bool isStreakBroken = false,
    int brokenStreakCount = 0,
    int remainingRecoveries = 3,
    VoidCallback? onRecover,
    StreakManager? streakManager,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => StreakCelebrationDialog(
            streakDays: streakDays,
            message: message,
            isStreakBroken: isStreakBroken,
            brokenStreakCount: brokenStreakCount,
            remainingRecoveries: remainingRecoveries,
            onRecover: onRecover,
            streakManager: streakManager,
            onDismiss: () => Navigator.of(context).pop(),
          ),
    );
  }

  @override
  State<StreakCelebrationDialog> createState() =>
      _StreakCelebrationDialogState();
}

class _StreakCelebrationDialogState extends State<StreakCelebrationDialog>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _rotationController;
  late AnimationController _iconController;
  late AnimationController _morphController;
  late AnimationController _glowController;
  late AnimationController _confettiController;
  late AnimationController _rainbowController;
  late AnimationController _starBurstController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _morphAnimation;
  late Animation<double> _explosionAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _rainbowAnimation;
  late Animation<double> _starBurstAnimation;
  bool _isRecovering = false;
  bool _showRecovered = false;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _iconController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _morphController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _rainbowController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _starBurstController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOut),
    );

    _morphAnimation = CurvedAnimation(
      parent: _morphController,
      curve: Curves.easeInOutCubic,
    );

    _explosionAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.0,
          end: 0.3,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 40.0,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0.3,
          end: 1.5,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 30.0,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.5,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30.0,
      ),
    ]).animate(_morphController);

    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _rainbowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rainbowController, curve: Curves.linear),
    );

    _starBurstAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _starBurstController, curve: Curves.easeOut),
    );

    _scaleController.forward();
    if (!widget.isStreakBroken) {
      _rotationController.forward();
      // Start special animations for 365+ days
      if (widget.streakDays >= 365) {
        _rainbowController.repeat();
        _starBurstController.repeat();
      } else if (widget.streakDays >= 100) {
        // For 100+ days, slower star burst animation
        _starBurstController.repeat();
      }
    }
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _rotationController.dispose();
    _iconController.dispose();
    _morphController.dispose();
    _glowController.dispose();
    _confettiController.dispose();
    _rainbowController.dispose();
    _starBurstController.dispose();
    super.dispose();
  }

  Future<void> _handleRecover() async {
    setState(() {
      _isRecovering = true;
      _showRecovered = false;
    });

    _glowController.repeat(reverse: true);

    await Future.delayed(const Duration(milliseconds: 300));
    await _morphController.forward();

    _glowController.stop();

    widget.onRecover?.call();

    setState(() {
      _showRecovered = true;
      _isRecovering = false;
    });

    _confettiController.forward(from: 0);

    await Future.delayed(const Duration(milliseconds: 3000));
  }

  void _closeDialog() {
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  IconData _getStreakIconForDays(int days) {
    if (days >= 365) {
      return Icons.emoji_events; // Trophy - Legendary
    } else if (days >= 200) {
      return Icons.stars; // Stars - Epic High
    } else if (days >= 150) {
      return Icons.workspace_premium; // Premium badge - Epic Mid
    } else if (days >= 100) {
      return Icons.military_tech; // Medal - Epic Low
    } else if (days >= 80) {
      return Icons.verified; // Verified - Master High
    } else if (days >= 65) {
      return Icons.shield; // Shield - Master Mid
    } else if (days >= 50) {
      return Icons.workspace_premium; // Premium - Master Low
    } else if (days >= 40) {
      return Icons.whatshot; // Strong flame - Advanced High
    } else if (days >= 30) {
      return Icons.whatshot; // Hot - Advanced Low
    } else if (days >= 21) {
      return Icons.local_fire_department; // Flame - Intermediate High
    } else if (days >= 14) {
      return Icons.local_fire_department; // Flame - Intermediate Low
    } else if (days >= 10) {
      return Icons.local_fire_department; // Small flame - Beginner+ High
    } else if (days >= 7) {
      return Icons.local_fire_department; // Small flame - Beginner+ Low
    } else {
      return Icons.local_fire_department; // Tiny flame - Starter
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFirstDay = widget.streakDays == 1 && !widget.isStreakBroken;
    final showRecoveryIndicator = !isFirstDay && !widget.isStreakBroken;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedBuilder(
          animation: Listenable.merge([_morphController, _rainbowController]),
          builder: (context, child) {
            final morphValue = _morphAnimation.value;

            // Special rainbow gradient for 365+ days (MOST SPECIAL)
            if (widget.streakDays >= 365 &&
                !widget.isStreakBroken &&
                !_isRecovering) {
              final rainbowValue = _rainbowAnimation.value;
              final hue = (rainbowValue * 360) % 360;
              final color1 = HSVColor.fromAHSV(1.0, hue, 0.8, 0.9).toColor();
              final color2 =
                  HSVColor.fromAHSV(1.0, (hue + 30) % 360, 0.8, 0.95).toColor();
              final color3 =
                  HSVColor.fromAHSV(1.0, (hue + 60) % 360, 0.7, 1.0).toColor();

              return Container(
                padding: const EdgeInsets.all(24),
                constraints: BoxConstraints(
                  minHeight: 560,
                  maxHeight: 560,
                  minWidth: 300,
                  maxWidth: 380,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color1, color2, color3],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: color2.withOpacity(0.6),
                      blurRadius: 40,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: _build365PlusContent(),
              );
            }

            // Special gradient for 100-364 days (SPECIAL but not as much as 365+)
            if (widget.streakDays >= 100 &&
                widget.streakDays < 365 &&
                !widget.isStreakBroken &&
                !_isRecovering) {
              // Use evolving gradient colors
              final gradientColors =
                  widget.streakManager?.getStreakGradientColors() ??
                  [Color(0xFFD84315), Color(0xFFFF6F00), Color(0xFFFFB300)];

              return Container(
                padding: const EdgeInsets.all(24),
                constraints: BoxConstraints(
                  minHeight: 560,
                  maxHeight: 560,
                  minWidth: 300,
                  maxWidth: 380,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      gradientColors[0],
                      Color.lerp(gradientColors[0], gradientColors[1], 0.5)!,
                      gradientColors[1],
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: gradientColors[0].withOpacity(0.5),
                      blurRadius: 35,
                      spreadRadius: 6,
                    ),
                  ],
                ),
                child: _build100PlusContent(),
              );
            }

            final Color startColor1, startColor2, startColor3;
            final Color endColor1, endColor2, endColor3;

            if (widget.isStreakBroken && !_showRecovered) {
              startColor1 = Color(0xFF1565C0);
              startColor2 = Color(0xFF1976D2);
              startColor3 = Color(0xFF42A5F5);
            } else {
              startColor1 = Color(0xFF1565C0);
              startColor2 = Color(0xFF1976D2);
              startColor3 = Color(0xFF42A5F5);
            }

            // Use evolving colors for end state
            final evolvedGradient =
                widget.streakManager?.getStreakGradientColors() ??
                [Color(0xFFFF6B00), Color(0xFFFFB800)];
            endColor1 = evolvedGradient[0];
            endColor2 =
                Color.lerp(evolvedGradient[0], evolvedGradient[1], 0.5)!;
            endColor3 = evolvedGradient[1];

            final gradientColors =
                _isRecovering
                    ? [
                      Color.lerp(startColor1, endColor1, morphValue)!,
                      Color.lerp(startColor2, endColor2, morphValue)!,
                      Color.lerp(startColor3, endColor3, morphValue)!,
                    ]
                    : (_showRecovered || !widget.isStreakBroken
                        ? [endColor1, endColor2, endColor3]
                        : [startColor1, startColor2, startColor3]);

            final shadowColor =
                _isRecovering
                    ? Color.lerp(
                      Color(0xFF1565C0).withOpacity(0.5),
                      endColor1.withOpacity(0.5),
                      morphValue,
                    )!
                    : (_showRecovered || !widget.isStreakBroken
                        ? endColor1.withOpacity(0.5)
                        : Color(0xFF1565C0).withOpacity(0.5));

            return Container(
              padding: const EdgeInsets.all(24),
              constraints: BoxConstraints(
                minHeight: 560,
                maxHeight: 560,
                minWidth: 300,
                maxWidth: 380,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: gradientColors,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: shadowColor,
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Recovery indicator at top right corner
                  if (showRecoveryIndicator)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.4),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.favorite, color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.remainingRecoveries}/3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Animated Streak Icon
                        SizedBox(height: 120, child: _buildAnimatedIcon()),
                        const SizedBox(height: 16),

                        // Streak Number or Broken Message
                        _buildStreakText(),

                        const SizedBox(height: 16),

                        // Motivational Message or Recovered Confirmation Card
                        if (_showRecovered)
                          _buildRecoveredCard()
                        else
                          _buildMotivationalMessage(),

                        const SizedBox(height: 16),

                        // Buttons
                        _buildButtons(isFirstDay),
                      ],
                    ),
                  ),

                  // Confetti particles layer - on top but with pointer events disabled
                  if (_showRecovered)
                    IgnorePointer(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: AnimatedBuilder(
                          animation: _confettiController,
                          builder: (context, child) {
                            return Stack(
                              children: List.generate(30, (index) {
                                final random = math.Random(index);
                                final startAngle =
                                    random.nextDouble() * 2 * math.pi;
                                final distance = 80 + random.nextDouble() * 120;
                                final confettiProgress =
                                    _confettiController.value;
                                final delay = random.nextDouble() * 0.3;
                                final adjustedProgress =
                                    ((confettiProgress - delay) / (1 - delay))
                                        .clamp(0.0, 1.0);

                                final centerX = 160.0;
                                final centerY = 200.0;

                                final x =
                                    centerX +
                                    distance *
                                        adjustedProgress *
                                        math.cos(startAngle);
                                final y =
                                    centerY +
                                    distance *
                                        adjustedProgress *
                                        math.sin(startAngle) +
                                    (adjustedProgress * adjustedProgress * 150);

                                final rotation = adjustedProgress * 4 * math.pi;
                                final opacity = (1.0 - adjustedProgress).clamp(
                                  0.0,
                                  1.0,
                                );

                                final colors = [
                                  Color(0xFFFF6F00),
                                  Color(0xFFFFD700),
                                  Color(0xFFFF4081),
                                  Color(0xFF00BCD4),
                                  Color(0xFF4CAF50),
                                  Color(0xFF9C27B0),
                                ];

                                return Positioned(
                                  left: x,
                                  top: y,
                                  child: Opacity(
                                    opacity: opacity,
                                    child: Transform.rotate(
                                      angle: rotation,
                                      child: Container(
                                        width: 6 + random.nextDouble() * 3,
                                        height: 10 + random.nextDouble() * 4,
                                        decoration: BoxDecoration(
                                          color: colors[index % colors.length],
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: colors[index %
                                                      colors.length]
                                                  .withOpacity(0.5),
                                              blurRadius: 4,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Special content builder for 100-364 day streaks
  Widget _build100PlusContent() {
    final showRecoveryIndicator = widget.streakDays != 1;
    final particleCount = widget.streakManager?.getParticleCount() ?? 12;

    return Stack(
      children: [
        // Subtle star particles (using dynamic particle count)
        AnimatedBuilder(
          animation: _starBurstController,
          builder: (context, child) {
            return Stack(
              children: List.generate(particleCount, (index) {
                final random = math.Random(index + 2000);
                final angle = (index / particleCount) * 2 * math.pi;
                final distance = 90 + random.nextDouble() * 60;
                final animValue =
                    (_starBurstAnimation.value + (index * 0.08)) % 1.0;

                final x = 160 + distance * animValue * math.cos(angle);
                final y = 240 + distance * animValue * math.sin(angle);
                final opacity = (1.0 - animValue) * 0.4;
                final size = 3 + random.nextDouble() * 3;

                return Positioned(
                  left: x,
                  top: y,
                  child: Opacity(
                    opacity: opacity,
                    child: Icon(Icons.star, size: size, color: Colors.white),
                  ),
                );
              }),
            );
          },
        ),

        // Recovery indicator at top right corner
        if (showRecoveryIndicator)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.4),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.remainingRecoveries}/3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Main content
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Icon
              SizedBox(height: 120, child: _buildAnimatedIcon()),
              const SizedBox(height: 16),

              // Streak Number with evolving title
              _buildStreakText(),

              const SizedBox(height: 16),

              // Special 100+ Message with evolving title
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.35),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getStreakIconForDays(widget.streakDays),
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          (widget.streakManager?.getEvolvingStreakTitle() ??
                                  'CENTURY CLUB')
                              .toUpperCase(),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          _getStreakIconForDays(widget.streakDays),
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.95),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Continue Button
              _buildButtons(false),
            ],
          ),
        ),
      ],
    );
  }

  // Special content builder for 365+ day streaks
  Widget _build365PlusContent() {
    final showRecoveryIndicator = widget.streakDays != 1;

    return Stack(
      children: [
        // Animated star particles in background
        AnimatedBuilder(
          animation: _starBurstController,
          builder: (context, child) {
            return Stack(
              children: List.generate(20, (index) {
                final random = math.Random(index + 1000);
                final angle = (index / 20) * 2 * math.pi;
                final distance = 100 + random.nextDouble() * 80;
                final animValue =
                    (_starBurstAnimation.value + (index * 0.05)) % 1.0;

                final x = 160 + distance * animValue * math.cos(angle);
                final y = 240 + distance * animValue * math.sin(angle);
                final opacity = (1.0 - animValue) * 0.6;
                final size = 4 + random.nextDouble() * 4;

                return Positioned(
                  left: x,
                  top: y,
                  child: Opacity(
                    opacity: opacity,
                    child: Icon(Icons.star, size: size, color: Colors.white),
                  ),
                );
              }),
            );
          },
        ),

        // Recovery indicator at top right corner
        if (showRecoveryIndicator)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.4),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.remainingRecoveries}/3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Main content
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Trophy Badge
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Text('👑', style: TextStyle(fontSize: 32)),
              ),
              const SizedBox(height: 16),

              // Animated Trophy Icon
              SizedBox(height: 120, child: _buildAnimatedIcon()),
              const SizedBox(height: 16),

              // Streak Number
              _buildStreakText(),

              const SizedBox(height: 16),

              // Special 365+ Message
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'LEGENDARY STATUS',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.95),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Continue Button
              _buildButtons(false),
            ],
          ),
        ),

        // Continuous confetti for 365+
        AnimatedBuilder(
          animation: _starBurstController,
          builder: (context, child) {
            return Stack(
              children: List.generate(15, (index) {
                final random = math.Random(index + 500);
                final x = random.nextDouble() * 320;
                final animValue =
                    (_starBurstAnimation.value + (index * 0.1)) % 1.0;
                final y = -20 + (animValue * 600);
                final rotation = animValue * 8 * math.pi;
                final opacity = (1.0 - animValue) * 0.8;

                final colors = [
                  Color(0xFFFFD700),
                  Color(0xFFFF6F00),
                  Color(0xFFFF4081),
                  Color(0xFF00BCD4),
                  Color(0xFF4CAF50),
                ];

                return Positioned(
                  left: x,
                  top: y,
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.rotate(
                      angle: rotation,
                      child: Container(
                        width: 6 + random.nextDouble() * 3,
                        height: 10 + random.nextDouble() * 4,
                        decoration: BoxDecoration(
                          color: colors[index % colors.length],
                          borderRadius: BorderRadius.circular(2),
                          boxShadow: [
                            BoxShadow(
                              color: colors[index % colors.length].withOpacity(
                                0.5,
                              ),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAnimatedIcon() {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _morphController,
        _glowController,
        _iconController,
      ]),
      builder: (context, child) {
        final morphValue = _morphAnimation.value;
        final explosionScale = _explosionAnimation.value;
        final glowValue = _glowAnimation.value;

        final showSnowflake = widget.isStreakBroken && !_showRecovered;
        final showFire =
            !widget.isStreakBroken || _isRecovering || _showRecovered;

        final snowflakeOpacity =
            _isRecovering
                ? (1.0 - (morphValue / 0.6).clamp(0.0, 1.0))
                : (showSnowflake ? 1.0 : 0.0);

        final fireOpacity =
            _isRecovering
                ? ((morphValue - 0.4) / 0.6).clamp(0.0, 1.0)
                : (showFire ? 1.0 : 0.0);

        final fireIcon =
            _isRecovering
                ? _getStreakIconForDays(widget.brokenStreakCount)
                : _getStreakIconForDays(widget.streakDays);

        final rotation = _isRecovering ? morphValue * 2 : 0.0;

        // Determine effective streak for visual effects
        final effectiveStreak =
            !widget.isStreakBroken && !_isRecovering ? widget.streakDays : 0;

        // Get progressive visual effects using streak manager if available
        final glowRings = _getGlowRings(effectiveStreak);
        final iconColor = Colors.white.withOpacity(fireOpacity);
        final iconShadows = _getIconShadow(effectiveStreak, fireOpacity);

        return Stack(
          alignment: Alignment.center,
          children: [
            // Progressive glow rings based on streak level
            ...glowRings,

            // Add box shadows as a separate container layer
            if (showFire)
              Opacity(
                opacity: fireOpacity,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: iconShadows,
                  ),
                ),
              ),

            // Recovery glow rings
            if (_isRecovering) ...[
              for (int i = 3; i > 0; i--)
                Opacity(
                  opacity: (glowValue * 0.3 * (i / 3)).clamp(0.0, 1.0),
                  child: Container(
                    width: 140 + (i * 30.0 * glowValue),
                    height: 140 + (i * 30.0 * glowValue),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0xFFFF6F00).withOpacity(0.0),
                          Color(0xFFFF6F00).withOpacity(0.3 * glowValue),
                          Color(0xFFFFD700).withOpacity(0.1 * glowValue),
                        ],
                      ),
                    ),
                  ),
                ),
            ],

            // Snowflake icon (broken streak)
            if (showSnowflake)
              Opacity(
                opacity: snowflakeOpacity,
                child: Transform.scale(
                  scale:
                      explosionScale *
                      (1.0 + (_iconController.value * 0.1)) *
                      snowflakeOpacity,
                  child: Transform.rotate(
                    angle: -rotation * 3.14159,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2 * snowflakeOpacity),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.lightBlueAccent.withOpacity(
                              0.5 * snowflakeOpacity,
                            ),
                            blurRadius: 30 * snowflakeOpacity,
                            spreadRadius: 10 * snowflakeOpacity,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.ac_unit,
                        size: 80,
                        color: Colors.white.withOpacity(snowflakeOpacity),
                      ),
                    ),
                  ),
                ),
              ),

            // Particle burst effect during recovery
            if (_isRecovering && morphValue > 0.3 && morphValue < 0.7)
              ...List.generate(8, (index) {
                final angle = (index / 8) * 2 * 3.14159;
                final distance = 60 * (morphValue - 0.3) * 5;
                final particleOpacity = (1.0 - ((morphValue - 0.3) * 5)).clamp(
                  0.0,
                  1.0,
                );

                return Positioned(
                  left: 100 + distance * math.cos(angle),
                  top: 100 + distance * math.sin(angle),
                  child: Opacity(
                    opacity: particleOpacity,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [Color(0xFFFFD700), Color(0xFFFF6F00)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFFF6F00).withOpacity(0.8),
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),

            // Fire icon with progressive effects
            if (showFire)
              Opacity(
                opacity: fireOpacity,
                child: Transform.scale(
                  scale:
                      explosionScale *
                      (_isRecovering ? (0.3 + fireOpacity * 0.7) : 1.0) *
                      (1.0 + (_iconController.value * 0.2)),
                  child: Transform.rotate(
                    angle:
                        _isRecovering
                            ? rotation * 3.14159
                            : _rotationAnimation.value * 2 * 3.14159,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            _getStreakGradientColors(
                              effectiveStreak,
                            )[0].withOpacity(0.5 * fireOpacity),
                            _getStreakGradientColors(
                              effectiveStreak,
                            )[1].withOpacity(0.35 * fireOpacity),
                            _getStreakGradientColors(
                              effectiveStreak,
                            )[0].withOpacity(0.15 * fireOpacity),
                          ],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.4 * fireOpacity),
                          width: 3 * fireOpacity,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _getStreakGradientColors(
                              effectiveStreak,
                            )[0].withOpacity(0.7 * fireOpacity),
                            blurRadius: 30 * fireOpacity,
                            spreadRadius: 5 * fireOpacity,
                          ),
                          BoxShadow(
                            color: _getStreakGradientColors(
                              effectiveStreak,
                            )[1].withOpacity(0.5 * fireOpacity),
                            blurRadius: 40 * fireOpacity,
                            spreadRadius: 3 * fireOpacity,
                          ),
                        ],
                      ),
                      child: Icon(fireIcon, size: 80, color: iconColor),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // Helper method to get progressive glow rings based on streak level with sub-milestones
  List<Widget> _getGlowRings(int streakDays) {
    final gradientColors = _getStreakGradientColors(streakDays);

    // Legendary (365+) - Epic quad rainbow pulsing rings
    if (streakDays >= 365) {
      return [
        for (int i = 4; i > 0; i--)
          Opacity(
            opacity: (0.8 * (i / 4) * (1.0 - _iconController.value * 0.2))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 40.0),
              height: 140 + (i * 40.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.7),
                    gradientColors[0].withOpacity(0.8),
                    gradientColors[1].withOpacity(0.6),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Epic High (200-364) - Quad rings with intense colors
    else if (streakDays >= 200) {
      return [
        for (int i = 4; i > 0; i--)
          Opacity(
            opacity: (0.75 * (i / 4) * (1.0 - _iconController.value * 0.2))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 38.0),
              height: 140 + (i * 38.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.08),
                    Colors.white.withOpacity(0.65),
                    gradientColors[0].withOpacity(0.75),
                    gradientColors[1].withOpacity(0.55),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Epic Mid (150-199) - Quad rings
    else if (streakDays >= 150) {
      return [
        for (int i = 4; i > 0; i--)
          Opacity(
            opacity: (0.72 * (i / 4) * (1.0 - _iconController.value * 0.2))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 36.0),
              height: 140 + (i * 36.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.06),
                    Colors.white.withOpacity(0.62),
                    gradientColors[0].withOpacity(0.72),
                    gradientColors[1].withOpacity(0.52),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Epic Low (100-149) - Strong fiery triple rings
    else if (streakDays >= 100) {
      return [
        for (int i = 3; i > 0; i--)
          Opacity(
            opacity: (0.75 * (i / 3) * (1.0 - _iconController.value * 0.2))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 35.0),
              height: 140 + (i * 35.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.65),
                    gradientColors[0].withOpacity(0.75),
                    gradientColors[1].withOpacity(0.55),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Master High (80-99) - Triple rings with high intensity
    else if (streakDays >= 80) {
      return [
        for (int i = 3; i > 0; i--)
          Opacity(
            opacity: (0.72 * (i / 3) * (1.0 - _iconController.value * 0.18))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 32.0),
              height: 140 + (i * 32.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.62),
                    gradientColors[0].withOpacity(0.72),
                    gradientColors[1].withOpacity(0.52),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Master Mid (65-79) - Triple rings
    else if (streakDays >= 65) {
      return [
        for (int i = 3; i > 0; i--)
          Opacity(
            opacity: (0.71 * (i / 3) * (1.0 - _iconController.value * 0.16))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 31.0),
              height: 140 + (i * 31.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.61),
                    gradientColors[0].withOpacity(0.71),
                    gradientColors[1].withOpacity(0.51),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Master Low (50-64) - Medium strong triple rings
    else if (streakDays >= 50) {
      return [
        for (int i = 3; i > 0; i--)
          Opacity(
            opacity: (0.7 * (i / 3) * (1.0 - _iconController.value * 0.15))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 30.0),
              height: 140 + (i * 30.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.6),
                    gradientColors[0].withOpacity(0.7),
                    gradientColors[1].withOpacity(0.5),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Advanced High (40-49) - Strong double rings
    else if (streakDays >= 40) {
      return [
        for (int i = 2; i > 0; i--)
          Opacity(
            opacity: (0.68 * (i / 2) * (1.0 - _iconController.value * 0.15))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 27.0),
              height: 140 + (i * 27.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.58),
                    gradientColors[0].withOpacity(0.68),
                    gradientColors[1].withOpacity(0.5),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Advanced Low (30-39) - Standard double rings
    else if (streakDays >= 30) {
      return [
        for (int i = 2; i > 0; i--)
          Opacity(
            opacity: (0.65 * (i / 2) * (1.0 - _iconController.value * 0.15))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 25.0),
              height: 140 + (i * 25.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.55),
                    gradientColors[0].withOpacity(0.65),
                    gradientColors[1].withOpacity(0.48),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Intermediate High (21-29) - Enhanced double rings
    else if (streakDays >= 21) {
      return [
        for (int i = 2; i > 0; i--)
          Opacity(
            opacity: (0.62 * (i / 2) * (1.0 - _iconController.value * 0.12))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 23.0),
              height: 140 + (i * 23.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.52),
                    gradientColors[0].withOpacity(0.62),
                    gradientColors[1].withOpacity(0.46),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Intermediate Low (14-20) - Light double glow rings
    else if (streakDays >= 14) {
      return [
        for (int i = 2; i > 0; i--)
          Opacity(
            opacity: (0.6 * (i / 2) * (1.0 - _iconController.value * 0.1))
                .clamp(0.0, 1.0),
            child: Container(
              width: 140 + (i * 22.0),
              height: 140 + (i * 22.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.white.withOpacity(0.5),
                    gradientColors[0].withOpacity(0.6),
                    gradientColors[1].withOpacity(0.45),
                  ],
                ),
              ),
            ),
          ),
      ];
    }
    // Beginner+ High (10-13) - Enhanced single ring
    else if (streakDays >= 10) {
      return [
        Opacity(
          opacity: (0.58 * (1.0 - _iconController.value * 0.1)).clamp(0.0, 1.0),
          child: Container(
            width: 165,
            height: 165,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.05),
                  Colors.white.withOpacity(0.48),
                  gradientColors[0].withOpacity(0.58),
                  gradientColors[1].withOpacity(0.42),
                ],
              ),
            ),
          ),
        ),
      ];
    }
    // Beginner+ Low (7-9) - Subtle single glow ring
    else if (streakDays >= 7) {
      return [
        Opacity(
          opacity: (0.55 * (1.0 - _iconController.value * 0.1)).clamp(0.0, 1.0),
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.05),
                  Colors.white.withOpacity(0.45),
                  gradientColors[0].withOpacity(0.55),
                  gradientColors[1].withOpacity(0.4),
                ],
              ),
            ),
          ),
        ),
      ];
    }
    // Starter (5-6) - Light single ring
    else if (streakDays >= 5) {
      return [
        Opacity(
          opacity: (0.5 * (1.0 - _iconController.value * 0.08)).clamp(0.0, 1.0),
          child: Container(
            width: 155,
            height: 155,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.04),
                  Colors.white.withOpacity(0.4),
                  gradientColors[0].withOpacity(0.5),
                  gradientColors[1].withOpacity(0.35),
                ],
              ),
            ),
          ),
        ),
      ];
    }
    // Starter Low (3-4) - Faint single ring
    else if (streakDays >= 3) {
      return [
        Opacity(
          opacity: (0.45 * (1.0 - _iconController.value * 0.08)).clamp(
            0.0,
            1.0,
          ),
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.03),
                  Colors.white.withOpacity(0.35),
                  gradientColors[0].withOpacity(0.45),
                  gradientColors[1].withOpacity(0.3),
                ],
              ),
            ),
          ),
        ),
      ];
    }

    // No glow rings for 1-2 days (beginner)
    return [];
  }

  // Helper method to get gradient colors based on streak level with sub-milestone progression
  List<Color> _getStreakGradientColors(int streakDays) {
    // Legendary tier - Purple spectrum (365+)
    if (streakDays >= 365) {
      return [const Color(0xFF9C27B0), const Color(0xFFBA68C8)];
    }
    // Epic tier - Pink/Magenta spectrum (100-364)
    else if (streakDays >= 200) {
      return [
        const Color(0xFF880E4F),
        const Color(0xFFC2185B),
      ]; // Deep magenta to dark pink
    } else if (streakDays >= 150) {
      return [
        const Color(0xFFC2185B),
        const Color(0xFFE91E63),
      ]; // Dark pink to bright pink
    } else if (streakDays >= 100) {
      return [
        const Color(0xFFE91E63),
        const Color(0xFFF48FB1),
      ]; // Bright pink to light pink
    }
    // Master tier - Deep red to orange spectrum (50-99)
    else if (streakDays >= 80) {
      return [
        const Color(0xFFB71C1C),
        const Color(0xFFD84315),
      ]; // Blood red to burnt orange
    } else if (streakDays >= 65) {
      return [
        const Color(0xFFD84315),
        const Color(0xFFE64A19),
      ]; // Burnt orange to red-orange
    } else if (streakDays >= 50) {
      return [
        const Color(0xFFBF360C),
        const Color(0xFFFF5722),
      ]; // Dark orange to bright red-orange
    }
    // Advanced tier - Orange spectrum (30-49)
    else if (streakDays >= 40) {
      return [
        const Color(0xFFE65100),
        const Color(0xFFFF6F00),
      ]; // Dark orange to vivid orange
    } else if (streakDays >= 30) {
      return [
        const Color(0xFFD84315),
        const Color(0xFFFF6F00),
      ]; // Reddish orange to vivid orange
    }
    // Intermediate tier - Orange to yellow spectrum (14-29)
    else if (streakDays >= 21) {
      return [
        const Color(0xFFFF6F00),
        const Color(0xFFFF8F00),
      ]; // Vivid orange to lighter orange
    } else if (streakDays >= 14) {
      return [
        const Color(0xFFE65100),
        const Color(0xFFFF9800),
      ]; // Dark orange to standard orange
    }
    // Beginner+ tier - Yellow-orange spectrum (7-13)
    else if (streakDays >= 10) {
      return [
        const Color(0xFFFF8F00),
        const Color(0xFFFFB300),
      ]; // Lighter orange to golden
    } else if (streakDays >= 7) {
      return [
        const Color(0xFFFF6F00),
        const Color(0xFFFFB300),
      ]; // Vivid orange to golden
    }
    // Starter tier - Yellow spectrum (3-6)
    else if (streakDays >= 5) {
      return [
        const Color(0xFFFFB300),
        const Color(0xFFFFD54F),
      ]; // Golden to light yellow
    } else if (streakDays >= 3) {
      return [
        const Color(0xFFFF9800),
        const Color(0xFFFFD54F),
      ]; // Orange-yellow to light yellow
    }
    // Beginner tier - Pale yellow (1-2)
    else {
      return [
        const Color(0xFFFFD700),
        const Color(0xFFFFE082),
      ]; // Gold to pale yellow
    }
  }

  // Helper method to get progressive shadow effects with sub-milestones
  List<BoxShadow> _getIconShadow(int streakDays, double opacity) {
    final gradientColors = _getStreakGradientColors(streakDays);

    // Legendary (365+) - Epic legendary shadows
    if (streakDays >= 365) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.7 * opacity),
          blurRadius: 45 * opacity,
          spreadRadius: 18 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.5 * opacity),
          blurRadius: 55 * opacity,
          spreadRadius: 12 * opacity,
        ),
      ];
    }
    // Epic High (200+) - Very intense shadows
    else if (streakDays >= 200) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.68 * opacity),
          blurRadius: 43 * opacity,
          spreadRadius: 17 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.48 * opacity),
          blurRadius: 53 * opacity,
          spreadRadius: 11 * opacity,
        ),
      ];
    }
    // Epic Mid (150-199) - Intense shadows
    else if (streakDays >= 150) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.65 * opacity),
          blurRadius: 42 * opacity,
          spreadRadius: 16 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.47 * opacity),
          blurRadius: 52 * opacity,
          spreadRadius: 11 * opacity,
        ),
      ];
    }
    // Epic Low (100-149) - Strong fiery shadows
    else if (streakDays >= 100) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.6 * opacity),
          blurRadius: 40 * opacity,
          spreadRadius: 15 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.45 * opacity),
          blurRadius: 50 * opacity,
          spreadRadius: 10 * opacity,
        ),
      ];
    }
    // Master High (80-99) - Strong shadows
    else if (streakDays >= 80) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.58 * opacity),
          blurRadius: 38 * opacity,
          spreadRadius: 14 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.43 * opacity),
          blurRadius: 48 * opacity,
          spreadRadius: 9 * opacity,
        ),
      ];
    }
    // Master Mid (65-79) - Medium-strong shadows
    else if (streakDays >= 65) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.56 * opacity),
          blurRadius: 36 * opacity,
          spreadRadius: 13 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.41 * opacity),
          blurRadius: 46 * opacity,
          spreadRadius: 9 * opacity,
        ),
      ];
    }
    // Master Low (50-64) - Medium strong shadows
    else if (streakDays >= 50) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.55 * opacity),
          blurRadius: 35 * opacity,
          spreadRadius: 12 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.4 * opacity),
          blurRadius: 45 * opacity,
          spreadRadius: 8 * opacity,
        ),
      ];
    }
    // Advanced High (40-49) - Enhanced warm shadows
    else if (streakDays >= 40) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.52 * opacity),
          blurRadius: 33 * opacity,
          spreadRadius: 11 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.37 * opacity),
          blurRadius: 43 * opacity,
          spreadRadius: 7 * opacity,
        ),
      ];
    }
    // Advanced Low (30-39) - Standard warm shadows
    else if (streakDays >= 30) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.5 * opacity),
          blurRadius: 32 * opacity,
          spreadRadius: 10 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.35 * opacity),
          blurRadius: 42 * opacity,
          spreadRadius: 6 * opacity,
        ),
      ];
    }
    // Intermediate High (21-29) - Enhanced medium shadows
    else if (streakDays >= 21) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.47 * opacity),
          blurRadius: 30 * opacity,
          spreadRadius: 9 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.32 * opacity),
          blurRadius: 40 * opacity,
          spreadRadius: 5 * opacity,
        ),
      ];
    }
    // Intermediate Low (14-20) - Light medium shadows
    else if (streakDays >= 14) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.45 * opacity),
          blurRadius: 28 * opacity,
          spreadRadius: 8 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.3 * opacity),
          blurRadius: 38 * opacity,
          spreadRadius: 5 * opacity,
        ),
      ];
    }
    // Beginner+ High (10-13) - Enhanced subtle shadows
    else if (streakDays >= 10) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.42 * opacity),
          blurRadius: 26 * opacity,
          spreadRadius: 7 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.27 * opacity),
          blurRadius: 36 * opacity,
          spreadRadius: 4 * opacity,
        ),
      ];
    }
    // Beginner+ Low (7-9) - Subtle shadows
    else if (streakDays >= 7) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.4 * opacity),
          blurRadius: 25 * opacity,
          spreadRadius: 6 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.25 * opacity),
          blurRadius: 35 * opacity,
          spreadRadius: 4 * opacity,
        ),
      ];
    }
    // Starter (5-6) - Light shadows
    else if (streakDays >= 5) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.37 * opacity),
          blurRadius: 23 * opacity,
          spreadRadius: 5 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.22 * opacity),
          blurRadius: 33 * opacity,
          spreadRadius: 3 * opacity,
        ),
      ];
    }
    // Starter Low (3-4) - Minimal shadows
    else if (streakDays >= 3) {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.35 * opacity),
          blurRadius: 22 * opacity,
          spreadRadius: 5 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.2 * opacity),
          blurRadius: 32 * opacity,
          spreadRadius: 3 * opacity,
        ),
      ];
    }
    // Beginner (1-2) - Very minimal shadows
    else {
      return [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.32 * opacity),
          blurRadius: 20 * opacity,
          spreadRadius: 4 * opacity,
        ),
        BoxShadow(
          color: gradientColors[1].withOpacity(0.18 * opacity),
          blurRadius: 30 * opacity,
          spreadRadius: 2 * opacity,
        ),
      ];
    }
  }

  Widget _buildStreakText() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!_isRecovering && !_showRecovered && widget.isStreakBroken) ...[
          Text(
            'Streak Ended',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Your ${widget.brokenStreakCount}-day streak got cold ❄️',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ] else if (_isRecovering) ...[
          Text(
            'Recovering...',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Bringing back the fire! 🔥',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ] else if (_showRecovered) ...[
          Text(
            '${widget.brokenStreakCount}',
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          Text(
            'Streak Recovered!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ] else ...[
          Text(
            '${widget.streakDays}',
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          Text(
            widget.streakDays >= 365
                ? 'Day Streak! 🏆'
                : (widget.streakDays >= 100 ? 'Day Streak! 🏅' : 'Day Streak!'),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMotivationalMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        _isRecovering
            ? "Transforming cold to fire..."
            : (widget.isStreakBroken
                ? "Don't worry! You can recover your streak and keep going. 💪"
                : widget.message),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildRecoveredCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 24),
              const SizedBox(width: 8),
              Text(
                'Successfully Recovered',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Your ${widget.brokenStreakCount}-day streak has been restored!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${widget.remainingRecoveries - 1} recoveries remaining this month',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.85),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtons(bool isFirstDay) {
    if (widget.isStreakBroken && !_showRecovered) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.remainingRecoveries > 0) ...[
            ElevatedButton(
              onPressed: _isRecovering ? null : _handleRecover,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Color(0xFF1565C0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 8,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite),
                  const SizedBox(width: 8),
                  Text(
                    _isRecovering
                        ? 'Recovering...'
                        : 'Recover Streak (${widget.remainingRecoveries} left)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            if (!_isRecovering) const SizedBox(height: 12),
          ],
          if (!_isRecovering)
            OutlinedButton(
              onPressed: widget.onDismiss,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white, width: 2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                widget.remainingRecoveries > 0
                    ? 'Start Fresh'
                    : 'Start New Streak',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      );
    } else {
      // Get dynamic button color based on streak
      final buttonColor =
          widget.streakManager?.getEvolvingStreakColor() ??
          (widget.streakDays >= 365
              ? Color(0xFF9C27B0)
              : widget.streakDays >= 100
              ? Color(0xFFD84315)
              : Color(0xFFFF6F00));

      return ElevatedButton(
        onPressed: _showRecovered ? _closeDialog : widget.onDismiss,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: buttonColor,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 8,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _showRecovered
                  ? 'Continue Learning'
                  : (isFirstDay ? 'Start Learning' : 'Continue Learning'),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward),
          ],
        ),
      );
    }
  }
}

/// Compact streak display widget for navbar or header
class StreakDisplayWidget extends StatelessWidget {
  final int streakDays;
  final VoidCallback? onTap;
  final StreakManager? streakManager;

  const StreakDisplayWidget({
    super.key,
    required this.streakDays,
    this.onTap,
    this.streakManager,
  });

  @override
  Widget build(BuildContext context) {
    // Use dynamic methods if streakManager provided
    final icon = streakManager?.getEvolvingStreakIcon() ?? _getStreakIcon();
    final gradientColors =
        streakManager?.getStreakGradientColors() ?? _getGradientColors();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradientColors),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradientColors[0].withOpacity(0.4),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 4),
            Text(
              '$streakDays',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getStreakIcon() {
    if (streakDays >= 365) {
      return Icons.emoji_events;
    } else if (streakDays >= 100) {
      return Icons.military_tech;
    } else if (streakDays >= 50) {
      return Icons.workspace_premium;
    } else if (streakDays >= 30) {
      return Icons.whatshot;
    } else {
      return Icons.local_fire_department;
    }
  }

  List<Color> _getGradientColors() {
    if (streakDays >= 365) {
      return [const Color(0xFF9C27B0), const Color(0xFFBA68C8)];
    } else if (streakDays >= 100) {
      return [const Color(0xFFE91E63), const Color(0xFFF48FB1)];
    } else if (streakDays >= 50) {
      return [const Color(0xFFBF360C), const Color(0xFFFF5722)];
    } else if (streakDays >= 30) {
      return [const Color(0xFFD84315), const Color(0xFFFF6F00)];
    } else if (streakDays >= 14) {
      return [const Color(0xFFE65100), const Color(0xFFFF9800)];
    } else if (streakDays >= 7) {
      return [const Color(0xFFFF6F00), const Color(0xFFFFB300)];
    } else if (streakDays >= 3) {
      return [const Color(0xFFFF9800), const Color(0xFFFFD54F)];
    } else {
      return [const Color(0xFFFFD700), const Color(0xFFFFE082)];
    }
  }
}

/// Detailed streak statistics widget
class StreakStatisticsCard extends StatelessWidget {
  final StreakManager streakManager;

  const StreakStatisticsCard({super.key, required this.streakManager});

  @override
  Widget build(BuildContext context) {
    final nextMilestone = streakManager.getNextMilestone();
    final gradientColors = streakManager.getStreakGradientColors();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                streakManager.getEvolvingStreakIcon(),
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Streak',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      streakManager.getEvolvingStreakTitle(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _buildStatRow(
            'Current Streak',
            '${streakManager.currentStreak} days',
            Icons.whatshot,
          ),
          const SizedBox(height: 12),

          _buildStatRow(
            'Longest Streak',
            '${streakManager.longestStreak} days',
            Icons.emoji_events,
          ),
          const SizedBox(height: 12),

          _buildStatRow(
            'Total Active Days',
            '${streakManager.totalActiveDays} days',
            Icons.calendar_today,
          ),

          if (nextMilestone != null) ...[
            const SizedBox(height: 20),
            Divider(color: Colors.white.withOpacity(0.3)),
            const SizedBox(height: 16),

            Text(
              'Next Milestone',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: streakManager.currentStreak / nextMilestone.days,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      minHeight: 8,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${nextMilestone.daysRemaining} days',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Until ${nextMilestone.days} day milestone! 🎯',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
