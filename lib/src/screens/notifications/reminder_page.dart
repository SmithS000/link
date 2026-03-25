import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:link/src/models/reminder_model.dart';
import 'package:link/src/provider/reminder_provider.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

class ReminderPage extends StatefulWidget {
  const ReminderPage({super.key});

  @override
  State<ReminderPage> createState() => _ReminderPageState();
}

class _ReminderPageState extends State<ReminderPage> {
  DateTime _currentDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.week;

  String formatEventDate(DateTime date) {
    return DateFormat('EEE, MMM d • hh:mm a').format(date);
  }

  /// Check if a day has reminders
  bool _hasReminder(List<ReminderModel> reminders, DateTime day) {
    return reminders.any((r) {
      final date = r.eventDateTime;
      return date.year == day.year &&
          date.month == day.month &&
          date.day == day.day;
    });
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ReminderProvider>().fetchReminders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReminderProvider>();

    final reminders = provider.reminders;
    final selectedReminders = provider.remindersForDate(_selectedDay);

    return Scaffold(
      appBar: AppBar(title: const Text("Reminders")),
      body: Column(
        children: [
          /// Calendar
          TableCalendar(
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            focusedDay: _currentDay,
            calendarFormat: _calendarFormat,
            availableCalendarFormats: const {CalendarFormat.week: "Week"},
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _currentDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            headerStyle: const HeaderStyle(formatButtonVisible: false),
            calendarStyle: const CalendarStyle(
              selectedDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              markerDecoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
            /// Show markers for days with reminders
            eventLoader: (day) => _hasReminder(reminders, day) ? [1] : [],
          ),

          const SizedBox(height: 10),

          /// Selected Date Label
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              DateFormat('EEEE, MMM d').format(_selectedDay),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          /// Reminder List
          Expanded(
            child: provider.loading
                ? const Center(child: CircularProgressIndicator())
                : provider.error != null
                    ? Center(child: Text(provider.error!))
                    : selectedReminders.isEmpty
                        ? const Center(child: Text("No reminders for this day"))
                        : ListView.builder(
                            itemCount: selectedReminders.length,
                            itemBuilder: (context, index) {
                              final r = selectedReminders[index];

                              return Card(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                child: ListTile(
                                  title: Text(
                                    r.title,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Text(
                                    "Remind at: ${formatEventDate(r.remindAt)}",
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete),
                                    onPressed: () async {
                                      try {
                                        await context
                                            .read<ReminderProvider>()
                                            .removeReminder(r.id);
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Failed to delete reminder"),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}