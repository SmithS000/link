import 'package:link/src/models/event_model.dart';
import 'package:link/src/services/event_services.dart';

class EventRepository {
  final EventServices _eventServices = EventServices();

  // Fetch all events
  Future<List<EventModel>> fetchEvents() {
    return _eventServices.getEvents();
  }
  Future<List<EventModel>> fetchEventsBySearch({Map<String, dynamic>? filters}) {
    return _eventServices.getEventsBySearch(
      categories: filters?['categories'],
      upcoming: filters?['upcoming'],
      type: filters?['type'],
      lat: filters?['lat'],
      lng: filters?['lng'],
      radius: filters?['radius'],
      search: filters?['search'],
      location: filters?['location'],
      limit: filters?['limit'] ?? 10,
      offset: filters?['offset'] ?? 0,
    );
  }
  

  // Create a new event
  Future<EventModel> createEvent(EventModel event) {
    return _eventServices.createEvent(event);
  }

  // Update an existing event
  Future<EventModel> updateEvent(int id, EventModel event) {
    return _eventServices.updateEvent(id, event);
  }

  // Delete an event
  Future<EventModel> deleteEvent(int id) {
    return _eventServices.deleteEvent(id);
  }
}