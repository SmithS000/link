import 'dart:convert';

import 'package:link/src/api/api_client.dart';
import 'package:link/src/models/reminder_model.dart';
import 'package:link/src/widgets/reminder.dart';

class ReminderService {
  //////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> createReminder(
    int eventId,
    DateTime remindBefore,
  ) async {
    try {
      final response = await ApiClient.post(
        "/api/notification/createReminder",
        {"eventId": eventId, "remindBefore": remindBefore.toIso8601String()},
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        
        print("data2: $data");
        return data;
      } else {
        throw Exception(data['message'] ?? "reminder failed");
      }
    } catch (e) {
      print("reminder error: $e");

      rethrow;
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<List<ReminderModel>> getReminders() async {
    try {
      final response = await ApiClient.get("/api/notification/getReminder");
      final decoded = jsonDecode(response.body);

      print(response.statusCode);
      print(response.body);

      if (response.statusCode == 200) {
        final List reminder = decoded['data'];

        return reminder.map((e) => ReminderModel.fromJson(e)).toList();
      } else {
        throw Exception(decoded['message'] ?? "reminder failed");
      }
    } catch (e) {
      print("error getting reminder: $e");
      

      rethrow;
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> deleteReminder(int id) async {
    try {
      await ApiClient.delete("/api/notification/deleteReminder/$id");
    } catch (e) {
      print("error deleting reminder: $e");

      rethrow;
    }
  }
}
