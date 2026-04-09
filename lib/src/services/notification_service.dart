import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as timezone;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Initialize notifications and request permission
  Future<void> init() async {
    if (_initialized) return; // Prevent double init

    // Initialize timezone database
    tz.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    await _notifications.initialize(
      settings: InitializationSettings(android: android),
    );

    // Request notification permission on Android 13+
    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    _initialized = true;
  }

  /// Schedule a one-time notification
Future<void> scheduleReminder({
  required int id,
  required String title,
  required DateTime remindAt,
}) async {
  if (!_initialized) {
    await init();
  }

  final bigTextStyle = BigTextStyleInformation(
    "Your event \"$title\" is coming up.\n"
    "Scheduled time: ${remindAt.toLocal()}",
    contentTitle: "Event Reminder",
  );

  await _notifications.zonedSchedule(
    id: id,
    title: "Reminder: $title",
    body: "Your event starts soon",
    scheduledDate: timezone.TZDateTime.from(remindAt, timezone.local),
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        'event_channel',
        'Event Reminders',
        channelDescription: 'Notifications for upcoming events',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
        enableLights: true,
        color: const Color(0xFF6C63FF),
        icon: '@mipmap/ic_launcher',
        styleInformation: bigTextStyle,
      ),
    ),
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  );
}

  /// Cancel a scheduled notification
  Future<void> cancelReminder(int id) async {
    if (!_initialized) return;
    await _notifications.cancel(id: id);
  }
}
