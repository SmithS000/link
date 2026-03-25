import 'package:link/src/models/reminder_model.dart';
import 'package:link/src/services/alarm_service.dart';
import 'package:link/src/services/notification_service.dart';
import 'package:link/src/services/reminder_service.dart';
import 'dart:math';



class ReminderRepository {
  final ReminderService _service = ReminderService();
  final NotificationService _notificationService = NotificationService();

  /// Initialize notification service
  Future<void> init() async {
    await _notificationService.init();
  }

  /// Create a reminder (backend + local notification)
  //////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> createReminder(
  int eventId,
  DateTime remindBefore,
  DateTime reminderTime,
) async {
  // Check exact alarm permission
  bool canSchedule = await ExactAlarmPermission.canScheduleExactAlarms();

  if (!canSchedule) {
    await ExactAlarmPermission.requestPermission();
    canSchedule = await ExactAlarmPermission.canScheduleExactAlarms();
    if (!canSchedule) {
      print("Exact alarms not permitted, using inexact scheduling.");
    }
  }

  // Create reminder on backend
  final data = await _service.createReminder(eventId, remindBefore);

  // Safe 32-bit ID for local notification
  final reminderId = (data['id'] is int)
      ? (data['id'] as int) % 2147483647
      : Random().nextInt(2147483647);

  // Schedule local notification
  //////////////////////////////////////////////////////////////////////////////
  await _notificationService.scheduleReminder(
    id: reminderId,
    title: data['title'] ?? "Event Reminder",
    remindAt: reminderTime,
  );
  /////////////////////////////////////////////////////////////////////////////
  await _notificationService.scheduleReminder(
    id: reminderId,
    title: data['title'] ?? "Upcoming Event Reminder",
    remindAt: remindBefore,
  );
  
  
  return {
    'id': data['id'],
    'eventId': eventId,
    'remindBefore': remindBefore.toIso8601String(),
    'remindAt': reminderTime.toIso8601String(),
    'title': data['title'] ?? 'Untitled Event',
  };
}
  /// Get reminders from backend
  //////////////////////////////////////////////////////////////////////////////
  Future<List<ReminderModel>> getReminders() async {
    return _service.getReminders();
  }

  /// Delete a reminder (backend + cancel notification)
  //////////////////////////////////////////////////////////////////////////////
Future<void> deleteReminder(int id) async {
  // final intId = int.tryParse(id) ?? 0;

  await _service.deleteReminder(id); // backend expects string now
  await _notificationService.cancelReminder(id); // notifications need int
}
}