import 'dart:convert';

import 'package:http/http.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/api/api_client.dart';

//Responsible for communicating with backend endpoints.


class EventServices {
  Future<List<EventModel>> getEvents() async {
    try {
      final response = await ApiClient.get("/api/event/getAllEvents");

      // print('STATUS CODE: ${response.statusCode}');
      // print('RESPONSE BODY: ${response.body}');

      if (response.statusCode == 200) {

         final decoded = jsonDecode(response.body);

         final List events = decoded['data'];
        return events.map((e) => EventModel.fromJSON(e)).toList();
      } else {
        throw Exception("Failed to load event");
      }
    } catch (e) {
      rethrow;
    }
  }



  Future<EventModel> createEvent(EventModel eventbody) async {
    try {
      final response = await ApiClient.post(
        '/api/event/createEvents',
        eventbody.toJSON(),
      );

      if (response.body.isEmpty) {
        throw Exception("Empty response from server");
      }

      print(response.statusCode);
      print(response.body);
      print("required fields for bookmark creation: ${eventbody.toJSON()}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
          final data = json['data']; 
           
        return EventModel.fromJSON(data);
      } else {
        String message = "Failed to create event";

        try {
          final errorData = jsonDecode(response.body);
          if (errorData['message'] != null) {
            message = errorData['message'];
          }
        } catch (_) {}

        throw Exception(message);
      }
    } catch (e) {
      throw Exception("Error creating event: $e");
    }
  }



  Future<EventModel> updateEvent(int id, EventModel eventBody) async {
    try {
      final response = await ApiClient.put(
        "/api/event/updateEvents/$id",
        eventBody.toJSON(),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return EventModel.fromJSON(data);
      } else {
        throw Exception("Failed to update event");
      }
    } catch (e) {
      throw Exception("Error update event: $e");
    }
  }



  Future<EventModel> deleteEvent(int id) async {
    try {
      final response = await ApiClient.delete("/api/event/deleteEvent/$id");
      
       if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return EventModel.fromJSON(data);
      } else {
        throw Exception("Failed to delete event");
      }

    } catch (e) {
      throw Exception("Error deleting event: $e");
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<List<EventModel>> getEventsBySearch({
  String? categories,
  bool? upcoming,
  String? type,
  double? lat,
  double? lng,
  double? radius,
  String? search,
  String? location,
  int limit = 10,
  int offset = 0,
}) async {
  final queryParams = <String, String>{};

  if (categories != null) queryParams['categories'] = categories;
  if (upcoming != null) queryParams['upcoming'] = upcoming.toString();
  if (type != null) queryParams['type'] = type;
  if (lat != null) queryParams['lat'] = lat.toString();
  if (lng != null) queryParams['lng'] = lng.toString();
  if (radius != null) queryParams['radius'] = radius.toString();
  if (search != null) queryParams['search'] = search;
  if (location != null) queryParams['location'] = location;
  queryParams['limit'] = limit.toString();
  queryParams['offset'] = offset.toString();

  final uri = Uri(
    path: '/api/event/search',
    queryParameters: queryParams,
  );
 

  final response = await ApiClient.get(uri.toString());

  print("URL: ${response.request?.url}");
  print("STATUS: ${response.statusCode}");
  print("BODY: ${response.body}");

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    final List events = decoded['data'];
    return events.map((e) => EventModel.fromJSON(e)).toList();
  } else {
    throw Exception('Failed to load events');
  }
}
}
