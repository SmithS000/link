class ReminderModel {
  final int id;
  final int eventId;          
  final String title;
  final DateTime eventDateTime;
  final DateTime remindAt;
  final int remindBefore;

  ReminderModel({
    required this.id,
    required this.eventId,
    required this.title,
    required this.eventDateTime,
    required this.remindAt,
    required this.remindBefore,
  });

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      eventId: json['event_id'] is int
          ? json['event_id']
          : int.tryParse(json['event_id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      eventDateTime: DateTime.tryParse(json['start_datetime'] ?? '') ?? DateTime.now(),
      remindAt: DateTime.tryParse(json['remind_at'] ?? '') ?? DateTime.now(),
      remindBefore: int.tryParse(json['remind_before']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "event_id": eventId,
      "title": title,
      "remind_at": remindAt.toIso8601String(),
      "start_datetime": eventDateTime.toIso8601String(),
      "remind_before": remindBefore,
    };
  }

  @override
  String toString() {
    return 'ReminderModel(id: $id, eventId: $eventId, title: $title, '
        'eventDateTime: $eventDateTime, remindAt: $remindAt, remindBefore: $remindBefore)';
  }
}
