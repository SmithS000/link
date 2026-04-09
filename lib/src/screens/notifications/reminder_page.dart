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

  // Kinetic Design Palette
  final Color primary = const Color(0xFF4a40e0);
  final Color primaryContainer = const Color(0xFF9795ff);
  final Color background = const Color(0xFFf4f6ff);
  final Color surfaceContainerLowest = const Color(0xFFffffff);
  final Color surfaceContainerLow = const Color(0xFFeaf1ff);
  final Color onSurface = const Color(0xFF203044);
  final Color onSurfaceVariant = const Color(0xFF4d5d73);
  final Color tertiary = const Color(0xFF983772);
  final Color secondary = const Color(0xFF00675e);

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ReminderProvider>().fetchReminders());
  }

  bool _hasReminder(List<ReminderModel> reminders, DateTime day) {
    return reminders.any((r) => isSameDay(r.eventDateTime, day));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReminderProvider>();
    final selectedReminders = provider.remindersForDate(_selectedDay);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: Text(
          "Reminders",
          style: TextStyle(color: onSurface, fontWeight: FontWeight.w800, fontFamily: 'Manrope', fontSize: 22),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Styled TableCalendar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: surfaceContainerLowest,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: onSurface.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
            ),
            child: TableCalendar(
              firstDay: DateTime.utc(2020),
              lastDay: DateTime.utc(2030),
              focusedDay: _currentDay,
              calendarFormat: _calendarFormat,
              availableCalendarFormats: const {CalendarFormat.week: "Week", CalendarFormat.month: "Month"},
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _currentDay = focusedDay;
                });
              },
              onFormatChanged: (format) => setState(() => _calendarFormat = format),
              eventLoader: (day) => _hasReminder(provider.reminders, day) ? [1] : [],
              
              // Kinetic Styling
              headerStyle: HeaderStyle(
                formatButtonVisible: true,
                formatButtonDecoration: BoxDecoration(color: primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                formatButtonTextStyle: TextStyle(color: primary, fontWeight: FontWeight.bold),
                titleTextStyle: TextStyle(color: onSurface, fontWeight: FontWeight.bold, fontSize: 16),
                leftChevronIcon: Icon(Icons.chevron_left, color: primary),
                rightChevronIcon: Icon(Icons.chevron_right, color: primary),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(color: primary.withOpacity(0.15), shape: BoxShape.circle),
                todayTextStyle: TextStyle(color: primary, fontWeight: FontWeight.bold),
                selectedDecoration: BoxDecoration(
                  gradient: LinearGradient(colors: [primary, primaryContainer]),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))],
                ),
                markerDecoration: BoxDecoration(color: tertiary, shape: BoxShape.circle),
                outsideDaysVisible: false,
                defaultTextStyle: TextStyle(color: onSurface, fontWeight: FontWeight.w600),
                weekendTextStyle: TextStyle(color: onSurface.withOpacity(0.6)),
              ),
            ),
          ),

          // Date Label & Badge
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('EEEE, MMM d').format(_selectedDay),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: onSurface, fontFamily: 'Manrope'),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    "${selectedReminders.length} TASKS",
                    style: TextStyle(color: primary, fontWeight: FontWeight.bold, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),

          // Reminder List
          Expanded(
            child: provider.loading
                ? Center(child: CircularProgressIndicator(color: primary))
                : selectedReminders.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: selectedReminders.length,
                        itemBuilder: (context, index) {
                          final r = selectedReminders[index];
                          final borderColors = [primary, tertiary, secondary];
                          return _buildKineticCard(r, borderColors[index % 3]);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildKineticCard(ReminderModel r, Color accent) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: onSurface.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 4, decoration: BoxDecoration(color: accent, borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)))),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.title, style: TextStyle(color: onSurface, fontWeight: FontWeight.bold, fontSize: 17, fontFamily: 'Manrope')),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 14, color: onSurfaceVariant.withOpacity(0.6)),
                        const SizedBox(width: 6),
                        Text(
                          "Remind at: ${DateFormat('hh:mm a').format(r.remindAt)}",
                          style: TextStyle(color: onSurfaceVariant.withOpacity(0.7), fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: onSurfaceVariant.withOpacity(0.4)),
              onPressed: () => context.read<ReminderProvider>().removeReminder(r.id),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_note, size: 64, color: primary.withOpacity(0.1)),
          const SizedBox(height: 16),
          Text("No reminders today", style: TextStyle(color: onSurfaceVariant, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}