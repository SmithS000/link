import 'package:flutter/material.dart';

class EventModel {
  int? id;
  String title;
  String? imageUrl;
  String location;
  String startDateTime;
  String endDateTime;
  double? price;
  String? type;
  String? category;
  String? description;
  double? latitude;
  double? longitude;
  int? capacity;
  String? organizer;

  EventModel({
    this.id,
    required this.title,
    this.imageUrl,
    required this.startDateTime,
    required this.endDateTime,
    this.price,
    this.type,
    required this.location,
    this.category,
    this.description,
    this.latitude,
    this.longitude,
    this.capacity,
    this.organizer
  });

  ///////////////////////////////////////////////////////////////////////////////
  factory EventModel.fromJSON(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
      title: json["title"] ?? "",
      imageUrl: json["image_url"] ?? "",
      location: json["location_name"] ?? "",
      startDateTime: json["start_datetime"] ?? "",
      endDateTime: json["end_datetime"] ?? "",
      price: json["price"] != null
          ? double.tryParse(json["price"].toString()) ?? 0.0
          : 0.0,
      category: json["category_name"] ?? "",
      type: json["name"] ?? "",
      description: json["description"] ?? "",
      latitude: json["latitude"] != null
          ? (json["latitude"] as num).toDouble()
          : 0.0,
      longitude: json["longitude"] != null
          ? (json["longitude"] as num).toDouble()
          : 0.0,
      capacity: json["max_attendees"] != null
          ? (json["max_attendees"] as int)
          : 0,
      organizer: json["organizer"] ?? "",
    );
  }

  ////////////////////////////////////////////////////////////////////////////////
  Map<String, dynamic> toJSON() {
    return {
      "id": id,
      "title": title,
      "image_url": imageUrl,
      "location_name": location,
      "start_datetime": startDateTime,
      "end_datetime": endDateTime,
      "price": price,
      "type_id": type,
      "category_id": category, 
      "description": description,
      "latitude": latitude,
      "longitude": longitude,
      "organizer_id": organizer,
      "max_attendees" : capacity,
    };
  }
}
