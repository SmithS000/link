//The repository connects Provider and Service.
import 'package:link/src/models/event_model.dart';
import 'package:link/src/services/event_services.dart';

class EventRepository {

  final EventServices _eventServices = EventServices();

  Future<List<EventModel>> fetchEvents() {
    return _eventServices.getEvents();
  }


  Future<EventModel> createEvent(EventModel event) {
    return _eventServices.createEvent(event);
  }
    
}
