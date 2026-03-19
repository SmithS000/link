import 'dart:convert';

import 'package:http/http.dart';
import 'package:link/src/models/enent_model.dart';
import 'package:link/src/api/api_client.dart';

//Responsible for communicating with backend endpoints.


class EventServices {
  Future<List<EventModel>> getEvents() async {
    try {
      final response = await ApiClient.get("/api/event/getAllEvents");

      print('STATUS CODE: ${response.statusCode}');
      print('RESPONSE BODY: ${response.body}');

      if (response.statusCode == 200) {

        // final List data = jsonDecode(response.body);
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

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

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
}
