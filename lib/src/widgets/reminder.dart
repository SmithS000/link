import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/provider/reminder_provider.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

class Reminder extends StatefulWidget {
  final EventModel eventModel;
  const Reminder({super.key, required this.eventModel});

  @override
  State<Reminder> createState() => _ReminderState();
}

class _ReminderState extends State<Reminder> {
  bool _setDate = false;
  bool _setTime = false;

  DateTime _currentDay = DateTime.now();
  DateTime? _selectedDay;
  TimeOfDay? _selectedTime;

  // ----------------------------- Format Helpers -----------------------------
  String _formatDate(DateTime? date) {
    if (date == null) return "Select a date";
    return "${date.day}/${date.month}/${date.year}";
  }

  String _formatTime(TimeOfDay? time) {
    if (time == null) return "Select a time";
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? "AM" : "PM";
    return "$hour:$minute $period";
  }

  String _fullReminderText() {
    if (_selectedDay == null && _selectedTime == null) return "No reminder set";
    final date = _selectedDay != null ? _formatDate(_selectedDay) : "";
    final time = _selectedTime != null ? _formatTime(_selectedTime) : "";
    return "$date ${time.isNotEmpty ? "• $time" : ""}";
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> _addReminder(int id, DateTime eventTime) async {
    if (!_setDate && !_setTime) return;

    final now = DateTime.now();

    final date = _setDate && _selectedDay != null ? _selectedDay! : now;
    final time = _setTime && _selectedTime != null
        ? _selectedTime!
        : TimeOfDay.fromDateTime(now);

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    final provider = context.read<ReminderProvider>();
    await provider.addReminder(id, selectedDateTime, eventTime);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Reminder set for ${_fullReminderText()}")),
    );

    debugPrint("Saved reminder for: $selectedDateTime");
  }

  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ////////////////////////////////////////////////////////////////////////
        SwitchListTile(
          title: const Text("Date"),
          subtitle: _setDate ? Text(_selectedDay != null ? _formatDate(_selectedDay) : "Select a date") : null,
          value: _setDate,
          onChanged: (val) => setState(() => _setDate = val),
          secondary: const Icon(Icons.calendar_month_outlined),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: SizedBox(
            height: 350,
            width: double.infinity,
            child: TableCalendar(
              firstDay: DateTime.utc(2020),
              lastDay: DateTime.utc(2030),
              focusedDay: _currentDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _currentDay = focusedDay;
                });
              },
              calendarStyle: const CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: const HeaderStyle(formatButtonVisible: false),
            ),
          ),
          crossFadeState: _setDate ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
        const Divider(),

        ////////////////////////////////////////////////////////////////////////
        SwitchListTile(
          title: const Text("Time"),
          subtitle: _setTime ? Text(_selectedTime != null ? _formatTime(_selectedTime) : "Select a time") : null,
          value: _setTime,
          onChanged: (val) => setState(() => _setTime = val),
          secondary: const Icon(Icons.access_time),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Container(
            height: 300,
            width: double.infinity,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              onDateTimeChanged: (value) => setState(() => _selectedTime = TimeOfDay.fromDateTime(value)),
            ),
          ),
          crossFadeState: _setTime ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
        const Divider(),

        ////////////////////////////////////////////////////////////////////////
        SwitchListTile(
          title: const Text("Urgent"),
          value: false,
          onChanged: (val) {},
          secondary: const Icon(Icons.alarm_on_outlined),
        ),

        ////////////////////////////////////////////////////////////////////////
        if (_setDate || _setTime)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _fullReminderText(),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),

        ////////////////////////////////////////////////////////////////////////
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _addReminder(widget.eventModel.id as int, parseDate(widget.eventModel.startDateTime) ?? DateTime.now()),
              child: const Text("Save Reminder"),
            ),
          ),
        ),
      ],
    );
  }
}
DateTime? parseDate(String? date) {
  if (date == null || date.isEmpty) return null;

  try {
    return DateTime.parse(date).toLocal();
  } catch (e) {
    return null;
  }
}


// DateTime? parseToDateTime(dynamic value) {
//   if (value == null) return null;

//   // Already a DateTime
//   if (value is DateTime) return value;

//   // If integer timestamp (milliseconds since epoch)
//   if (value is int) {
//     try {
//       return DateTime.fromMillisecondsSinceEpoch(value);
//     } catch (_) {
//       return null;
//     }
//   }

//   // If string (ISO 8601 or MySQL format)
//   if (value is String) {
//     try {
//       return DateTime.parse(value);
//     } catch (_) {
//       return null;
//     }
//   }

//   // If object with keys like {year, month, day, hour, minute, second}
//   if (value is Map<String, dynamic>) {
//     try {
//       final year = value['year'];
//       final month = value['month'];
//       final day = value['day'];
//       final hour = value['hour'] ?? 0;
//       final minute = value['minute'] ?? 0;
//       final second = value['second'] ?? 0;

//       if (year != null && month != null && day != null) {
//         return DateTime(year, month, day, hour, minute, second);
//       }
//     } catch (_) {
//       return null;
//     }
//   }

//   return null; // Could not parse
// }