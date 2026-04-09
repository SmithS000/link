import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/provider/reminder_provider.dart';

class Reminder extends StatefulWidget {
  final EventModel eventModel;
  const Reminder({super.key, required this.eventModel});

  @override
  State<Reminder> createState() => _ReminderState();
}

class _ReminderState extends State<Reminder> {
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

  // ----------------------------- Save Reminder -----------------------------
  Future<void> _addReminder(int id, DateTime eventTime) async {
    final provider = context.read<ReminderProvider>();

    if (!provider.dateEnabled && !provider.timeEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enable date or time")),
      );
      return;
    }

    final now = DateTime.now();

    final date = provider.dateEnabled && _selectedDay != null
        ? _selectedDay!
        : now;
    final time = provider.timeEnabled && _selectedTime != null
        ? _selectedTime!
        : TimeOfDay.fromDateTime(now);

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    final confirmation = await showConfirmationDialog(
      context: context,
      title: "Remind me",
      message: "Reminder set for ${_fullReminderText()}",
    );

    if (confirmation == true) {
      try {
        await provider.addReminder(id, selectedDateTime, eventTime);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Reminder set for ${_fullReminderText()}")),
        );

        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to create reminder")),
        );
      }
    }

    debugPrint("Saved reminder for: $selectedDateTime");
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReminderProvider>();

    return Column(
      children: [
        ////////////////////////////////////////////////////////////////////////
        SwitchListTile(
  title: const Text("Date"),
  subtitle: Text(
    _selectedDay != null
        ? _formatDate(_selectedDay)
        : "Select a date",
  ),
  value: provider.dateEnabled,
  onChanged: (val) {
    provider.setSwitch('date', val);

    if (val && _selectedDay == null) {
      setState(() {
        _selectedDay = DateTime.now();
        _currentDay = DateTime.now();
      });
    }

    if (!val) {
      setState(() {
        _selectedDay = null;
      });
    }
  },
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
      focusedDay: _selectedDay ?? _currentDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: (selectedDay, focusedDay) {
        if (selectedDay.isBefore(DateTime.now())) return;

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
  crossFadeState: provider.dateEnabled
      ? CrossFadeState.showSecond
      : CrossFadeState.showFirst,
  duration: const Duration(milliseconds: 300),
),
        const Divider(),

        ////////////////////////////////////////////////////////////////////////
    SwitchListTile(
  title: const Text("Time"),
  subtitle: Text(
    _selectedTime != null
        ? _formatTime(_selectedTime)
        : "Select a time",
  ),
  value: provider.timeEnabled,
  onChanged: (val) {
    provider.setSwitch('time', val);

    if (val && _selectedTime == null) {
      setState(() {
        _selectedTime = TimeOfDay.now();
      });
    }

    if (!val) {
      setState(() {
        _selectedTime = null;
      });
    }
  },
  secondary: const Icon(Icons.access_time),
),

AnimatedCrossFade(
  firstChild: const SizedBox.shrink(),
  secondChild: SizedBox(
    height: 300,
    width: double.infinity,
    child: CupertinoDatePicker(
      mode: CupertinoDatePickerMode.time,
      initialDateTime: DateTime.now(),
      onDateTimeChanged: (value) {
        setState(() {
          _selectedTime = TimeOfDay.fromDateTime(value);
        });
      },
    ),
  ),
  crossFadeState: provider.timeEnabled
      ? CrossFadeState.showSecond
      : CrossFadeState.showFirst,
  duration: const Duration(milliseconds: 300),
),
        const Divider(),

        ////////////////////////////////////////////////////////////////////////
        if (_selectedDay != null || _selectedTime != null)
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
              onPressed: () =>
               _addReminder(
                
                widget.eventModel.id as int,
                parseDate(widget.eventModel.startDateTime) ?? DateTime.now(),
              ),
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

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = "Yes",
  String cancelText = "Cancel",
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}
