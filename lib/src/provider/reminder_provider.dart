import 'package:flutter/material.dart';
import 'package:link/src/models/reminder_model.dart';
import 'package:link/src/repository/reminder_repository.dart';

class ReminderProvider extends ChangeNotifier {
  final ReminderRepository _repository = ReminderRepository();

  List<ReminderModel> _reminders = [];
  List<ReminderModel> get reminders => _reminders;

  bool _loading = false;
  String? _error;

  String? get error => _error;
  bool get loading => _loading;

  ReminderProvider() {
    init();
  }

  /////////////////////////////////////////////////////////////////////////////
  Future<void> init() async {
    await _repository.init();
    await fetchReminders();
  }

  /////////////////////////////////////////////////////////////////////////////

  Future<void> fetchReminders() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await _repository.getReminders();
      _reminders = data;
    } catch (e) {
      _error = "Failed to load reminders";
      debugPrint("fetchReminders error: $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /////////////////////////////////////////////////////////////////////////////
  Future<void> addReminder(
    int eventId,
    DateTime remindBefore,
    DateTime reminderTime,
  ) async {
    _loading = true;
    notifyListeners();

    try {
      final newReminder = await _repository.createReminder(
        eventId,
        remindBefore,
        reminderTime,
      );
      print("newReminder: $newReminder");

      _reminders.add(ReminderModel.fromJson(newReminder));
    } catch (e) {
      debugPrint("addReminder error: $e");
    }

    _loading = false;
    notifyListeners();
  }

  /////////////////////////////////////////////////////////////////////////////
  Future<void> removeReminder(int reminderId) async {
    _loading = true;
    notifyListeners();

    try {
      await _repository.deleteReminder(reminderId);
      _reminders.removeWhere((r) => r.id == reminderId);
    } catch (e) {
      debugPrint("removeReminder error: $e");
    }

    _loading = false;
    notifyListeners();
  }

  //////////////////////////////////////////////////////////////////////////////
  List<ReminderModel> remindersForDate(DateTime date) {
    final filtered = _reminders.where((r) {
      final d = r.eventDateTime;
      return d.year == date.year && d.month == date.month && d.day == date.day;
    }).toList()..sort((a, b) => a.eventDateTime.compareTo(b.eventDateTime));
    debugPrint(
      "Filtered reminders for ${date.toIso8601String()}: ${filtered.length}",
    );
    return filtered;
  }
}
