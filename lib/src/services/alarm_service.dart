import 'package:flutter/services.dart';

class ExactAlarmPermission {
  static const platform = MethodChannel('exact_alarm');

  // Check if exact alarms are allowed
  static Future<bool> canScheduleExactAlarms() async {
    try {
      final bool result = await platform.invokeMethod('checkExactAlarmPermission');
      return result;
    } on PlatformException catch (_) {
      return false;
    }
  }

  // Prompt user to grant exact alarms
  static Future<void> requestPermission() async {
    try {
      await platform.invokeMethod('requestExactAlarmPermission');
    } on PlatformException catch (e) {
      print("Failed to request exact alarm permission: ${e.message}");
    }
  }
}