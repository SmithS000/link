import 'package:flutter/material.dart';

class ReminderModel {
  final int id;
  final String eventId;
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
      id: json['id'],
      eventId: json['event_id'] ?? 0,
      title: json['title'] ?? '',
      remindAt: DateTime.parse(json['remind_at']),
      eventDateTime: DateTime.parse(json['start_datetime']),
      remindBefore: json['remind_before'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "event_id": eventId,
      "title": title,
      "remind_at": remindAt.toIso8601String(),
      "start_datetime": remindAt.toIso8601String(),
      "remind_before": remindBefore,
    };
  }
}
