import 'dart:math';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class LocalNotificationService {
  static final LocalNotificationService _instance =
      LocalNotificationService._internal();
  factory LocalNotificationService() => _instance;
  LocalNotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Notification messages for language learning
  final List<Map<String, String>> _notificationMessages = [
    {
      'title': '🎯 Time to practice!',
      'body': 'Just 5 minutes of practice can make a big difference today!'
    },
    {
      'title': '📚 Daily lesson awaits',
      'body': 'Your daily lesson is ready. Let\'s keep your streak going!'
    },
    {
      'title': '🌟 Learning reminder',
      'body': 'Every word you learn brings you closer to fluency!'
    },
    {
      'title': '🔥 Keep your streak alive!',
      'body': 'Don\'t break your learning streak. Practice now!'
    },
    {
      'title': '💡 Quick practice session',
      'body': 'Review your vocabulary in just a few minutes!'
    },
    {
      'title': '🎓 Master new words',
      'body': 'Time to expand your vocabulary. Start learning!'
    },
    {
      'title': '⚡ Power up your skills',
      'body': 'A quick session now will boost your language skills!'
    },
    {
      'title': '🌍 Explore new phrases',
      'body': 'Discover new phrases and expressions today!'
    },
    {
      'title': '✨ Daily progress time',
      'body': 'Small steps lead to big achievements. Practice now!'
    },
    {
      'title': '🚀 Level up today',
      'body': 'Your language journey continues. Let\'s learn something new!'
    },
    {
      'title': '📖 Story time',
      'body': 'Practice reading and improve your comprehension skills!'
    },
    {
      'title': '🎵 Language practice',
      'body': 'Make today count with a quick learning session!'
    },
    {
      'title': '🏆 Challenge yourself',
      'body': 'Take on today\'s challenge and earn your achievement!'
    },
    {
      'title': '💪 Stay consistent',
      'body': 'Consistency is key to language mastery. Practice now!'
    },
    {
      'title': '🎨 Creative learning',
      'body': 'Try a new learning approach today. Explore now!'
    },
  ];

  /// Get a random notification message
  Map<String, String> getRandomMessage() {
    final random = Random();
    return _notificationMessages[random.nextInt(_notificationMessages.length)];
  }

  /// Initialize the notification service
  Future<void> initialize() async {
    if (kIsWeb) return;

    // Initialize timezone data with location
    tz.initializeTimeZones();
    // Set local timezone (critical for notifications to work!)
    tz.setLocalLocation(
        tz.getLocation('Asia/Manila')); // Adjust to your timezone

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions
    await _requestPermissions();
  }

  /// Request notification permissions
  Future<void> _requestPermissions() async {
    if (kIsWeb) return;

    // Check and request notification permission
    final status = await Permission.notification.status;
    if (!status.isGranted) {
      final result = await Permission.notification.request();
      print('Notification permission: $result');
    }

    // For Android 13+ (API 33+), request scheduleExactAlarm permission
    final alarmStatus = await Permission.scheduleExactAlarm.status;
    print('Schedule exact alarm status: $alarmStatus');

    if (alarmStatus.isDenied) {
      final result = await Permission.scheduleExactAlarm.request();
      print('Schedule exact alarm permission: $result');
    }
  }

  /// Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - navigate to specific screen if needed
    print('Notification tapped: ${response.payload}');
  }

  /// Schedule random daily notifications
  Future<void> scheduleRandomDailyNotifications({
    int notificationsPerDay = 3,
    int startHour = 9,
    int endHour = 21,
  }) async {
    if (kIsWeb) return;

    // Cancel existing notifications first
    await cancelAllNotifications();

    final random = Random();
    final now = tz.TZDateTime.now(tz.local);

    print('Current time: $now');
    print('Scheduling $notificationsPerDay notifications per day for 7 days');

    int scheduledCount = 0;

    // Schedule notifications for the next 7 days
    for (int day = 0; day < 7; day++) {
      final availableHours = List<int>.generate(
        endHour - startHour,
        (index) => startHour + index,
      );

      // Shuffle hours to get random times
      availableHours.shuffle(random);

      // Schedule notifications for this day
      for (int i = 0;
          i < notificationsPerDay && i < availableHours.length;
          i++) {
        final hour = availableHours[i];
        final minute = random.nextInt(60);

        final scheduledDate = tz.TZDateTime(
          tz.local,
          now.year,
          now.month,
          now.day + day,
          hour,
          minute,
        );

        // Only schedule if the time is in the future
        if (scheduledDate.isAfter(now)) {
          final message = _notificationMessages[
              random.nextInt(_notificationMessages.length)];

          await _scheduleNotification(
            id: (day * 10) + i,
            title: message['title']!,
            body: message['body']!,
            scheduledDate: scheduledDate,
          );

          scheduledCount++;
          print(
              'Scheduled notification $scheduledCount: ${message['title']} at $scheduledDate');
        }
      }
    }

    print('Total notifications scheduled: $scheduledCount');

    // Verify scheduled notifications
    final pending = await getPendingNotifications();
    print('Pending notifications: ${pending.length}');
    for (var notif in pending) {
      print('  ID: ${notif.id}, Title: ${notif.title}, Body: ${notif.body}');
    }
  }

  /// Schedule a single notification
  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
  }) async {
    if (kIsWeb) return;

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'lingua_learn_daily',
      'Daily Learning Reminders',
      channelDescription: 'Notifications to remind you to practice daily',
      importance: Importance.max,
      priority: Priority.high,
      enableVibration: true,
      playSound: true,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: 'practice_reminder',
    );
  }

  /// Schedule repeating daily notification at specific time
  Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    if (kIsWeb) return;

    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    // If the scheduled time is in the past, schedule for tomorrow
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'lingua_learn_daily',
      'Daily Learning Reminders',
      channelDescription: 'Daily notifications to practice',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'daily_reminder',
    );
  }

  /// Show immediate notification
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'lingua_learn_instant',
      'Instant Notifications',
      channelDescription: 'Immediate notifications',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    await _notificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails,
      payload: 'instant_notification',
    );
  }

  /// Cancel a specific notification
  Future<void> cancelNotification(int id) async {
    if (kIsWeb) return;
    await _notificationsPlugin.cancel(id);
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    if (kIsWeb) return;
    await _notificationsPlugin.cancelAll();
  }

  /// Get pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    if (kIsWeb) return [];
    return await _notificationsPlugin.pendingNotificationRequests();
  }

  /// Check if notifications are enabled
  Future<bool> areNotificationsEnabled() async {
    if (kIsWeb) return false;
    final status = await Permission.notification.status;
    return status.isGranted;
  }

  /// Check if exact alarm permission is granted (Android 13+)
  Future<bool> canScheduleExactAlarms() async {
    if (kIsWeb) return false;
    if (await Permission.scheduleExactAlarm.isGranted) {
      return true;
    }
    return false;
  }
}
