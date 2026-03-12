import 'package:flutter/material.dart';

class EventModel {
  int? id;
  String eventTitle;
  String? imageUrl;
  String location;
  String date;
  double? cost;
  String? category;
  String? descriptions;
  double? latitude;
  double? longitude;

  EventModel({
    this.id,
    required this.eventTitle,
    this.imageUrl,
    required this.date,
    this.cost,
    required this.location,
    this.category,
    this.descriptions,
    this.latitude,
    this.longitude,
  });
}
