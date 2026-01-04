import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'database_connection.dart';
import 'initial_loading_screen.dart';
import 'local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Global variable to store preloaded animation
LottieComposition? preloadedSplashAnimation;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock screen orientation to portrait only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Initialize database FFI for desktop platforms
  DatabaseConnection.initializeFfi();

  // Only initialize notifications on mobile platforms
  if (!kIsWeb) {
    try {
      await LocalNotificationService().initialize();

      // Check if user has enabled daily reminders in settings
      final prefs = await SharedPreferences.getInstance();
      final notificationsEnabled =
          prefs.getBool('notifications_enabled') ?? true;
      final dailyReminder = prefs.getBool('daily_reminder') ?? true;

      if (notificationsEnabled && dailyReminder) {
        await LocalNotificationService().scheduleRandomDailyNotifications(
          notificationsPerDay: 3,
          startHour: 9,
          endHour: 21,
        );
        print('Daily notifications scheduled on app start');
      } else {
        print('Notifications disabled in settings - skipping scheduling');
      }
    } catch (e) {
      print('Failed to initialize notifications: $e');
      // Continue running the app even if notifications fail
    }
  }

  runApp(const MyApp());
}

// Preload animation without blocking the UI
Future<void> _preloadAnimation() async {
  try {
    preloadedSplashAnimation =
        await AssetLottie('assets/animations/splash.json').load();
    print('Splash animation preloaded successfully');
  } catch (e) {
    print('Failed to preload splash animation: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lingua Learn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'AlumniSans',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'AlumniSans', fontSize: 96.0),
          displayMedium: TextStyle(fontFamily: 'AlumniSans', fontSize: 78.0),
          displaySmall: TextStyle(fontFamily: 'AlumniSans', fontSize: 64.0),
          headlineLarge: TextStyle(fontFamily: 'AlumniSans', fontSize: 58.0),
          headlineMedium: TextStyle(fontFamily: 'AlumniSans', fontSize: 52.0),
          headlineSmall: TextStyle(fontFamily: 'AlumniSans', fontSize: 46.0),
          titleLarge: TextStyle(fontFamily: 'AlumniSans', fontSize: 42.0),
          titleMedium: TextStyle(fontFamily: 'AlumniSans', fontSize: 34.0),
          titleSmall: TextStyle(fontFamily: 'AlumniSans', fontSize: 28.0),
          bodyLarge: TextStyle(fontFamily: 'AlumniSans', fontSize: 30.0),
          bodyMedium: TextStyle(fontFamily: 'AlumniSans', fontSize: 28.0),
          bodySmall: TextStyle(fontFamily: 'AlumniSans', fontSize: 24.0),
          labelLarge: TextStyle(fontFamily: 'AlumniSans', fontSize: 28.0),
          labelMedium: TextStyle(fontFamily: 'AlumniSans', fontSize: 24.0),
          labelSmall: TextStyle(fontFamily: 'AlumniSans', fontSize: 22.0),
        ),
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            fontFamily: 'AlumniSans',
            fontSize: 32.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(
              fontFamily: 'AlumniSans',
              fontSize: 28.0,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: const TextStyle(
              fontFamily: 'AlumniSans',
              fontSize: 28.0,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            textStyle: const TextStyle(
              fontFamily: 'AlumniSans',
              fontSize: 28.0,
            ),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          labelStyle: TextStyle(fontFamily: 'AlumniSans', fontSize: 26.0),
          hintStyle: TextStyle(fontFamily: 'AlumniSans', fontSize: 26.0),
          helperStyle: TextStyle(fontFamily: 'AlumniSans', fontSize: 22.0),
          errorStyle: TextStyle(fontFamily: 'AlumniSans', fontSize: 22.0),
        ),
      ),
      home: const InitialLoadingScreen(),
    );
  }
}
