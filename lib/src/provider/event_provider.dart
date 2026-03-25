import 'package:flutter/widgets.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/repository/event_repository.dart';

class EventProvider with ChangeNotifier {
  List<EventModel> _events = [];
  final EventRepository _eventRepository = EventRepository();

  bool _isloading = false;

  List<EventModel> get events => _events;
  bool get isloading => _isloading;

  Future<void> fetchEvents() async {
    try {
      _isloading = true;
      notifyListeners();

      _events = await _eventRepository.fetchEvents();

      // print("EVENT COUNT: ${_events.length}");
    } catch (e) {
      print("Error fetching events: $e");
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  Future<void> addEvent(EventModel event) async {
    _isloading = true;
    notifyListeners();

    try {
      final newEvent = await _eventRepository.createEvent(event);
      _events.add(newEvent);
      
    } catch (e) {
      print('Error creating event: $e');

    } finally {

      _isloading = false;
      notifyListeners();
    }
  }
}
