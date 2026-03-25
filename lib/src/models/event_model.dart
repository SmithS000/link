import 'package:flutter/material.dart';

class EventModel {
  String? id;
  String title;
  String? imageUrl;
  String location;
  String startDateTime;
  String endDateTime;
  double? price;
  String? category;
  String? description;
  double? latitude;
  double? longitude;

  EventModel({
    this.id,
    required this.title,
    this.imageUrl,
    required this.startDateTime,
    required this.endDateTime,
    this.price,
    required this.location,
    this.category,
    this.description,
    this.latitude,
    this.longitude,
  });

  factory EventModel.fromJSON(Map<String, dynamic> json) {
    return EventModel(
      id: json['id']?.toString() ?? '',
      title: json["title"] ?? "",
      imageUrl: json["image_url"] ?? "",
      location: json["location"] ?? "",
      startDateTime: json["start_datetime"] ?? "",
      endDateTime: json["end_datetime"] ?? "",
      price: json["price"] != null
          ? double.parse(json["price"].toString())
          : 0.0,
      category: json["category"] ?? "",
      description: json["description"] ?? "",
      latitude: json["latitude"] != null
          ? (json["latitude"] as num).toDouble()
          : 0.0,
      longitude: json["longitude"] != null
          ? (json["longitude"] as num).toDouble()
          : 0.0,
    );
  }
  Map<String, dynamic> toJSON() {
    return {
      "id": id,
      "title": title,
      "image_url": imageUrl,
      "location": location,
      "start_datetime": startDateTime,
      "end_datetime": endDateTime,
      "price": price,
      "category": category,
      "description": description,
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}
