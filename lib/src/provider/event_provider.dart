import 'package:flutter/widgets.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/models/event_search_model.dart';
import 'package:link/src/repository/event_repository.dart';
import 'dart:math';

class EventProvider with ChangeNotifier {
  List<EventModel> _allEvents = [];
  List<EventModel> _categoryEvents = [];
  List<EventModel> _eventsBySearch = [];
  List<EventModel> _eventsUpcoming = [];
  List<EventModel> _eventsLocation = [];
  List<EventModel> _eventsByFilters = [];
 EventModel? _eventVariables;

  final EventRepository _eventRepository = EventRepository();

  bool _isLoading = false;

  List<EventModel> get eventsBYCategory => _categoryEvents;
  List<EventModel> get allEvents => _allEvents;
  List<EventModel> get eventsBySearch => _eventsBySearch;
  List<EventModel> get eventsUpcoming => _eventsUpcoming;
  List<EventModel> get eventsLocation => _eventsLocation;
  List<EventModel> get eventsByFilters => _eventsByFilters;
  EventModel? get eventVariables => _eventVariables;
  bool get isLoading => _isLoading;

  // Fetch events
  //////////////////////////////////////////////////////////////////////////////
  Future<void> fetchEvents({
    String? category,
    double? latitude,
    double? longitude,
    double? radiusKm,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _allEvents = await _eventRepository.fetchEvents();

      if (category != null) {
        _categoryEvents = _getEventsByCategory(category);
      }

      _eventsUpcoming = _getUpcomingEvents();

      if (latitude != null && longitude != null && radiusKm != null) {
        _eventsLocation = _getNearbyEvents(latitude, longitude, radiusKm);
      }

    } catch (e) {
      print("Error fetching events: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  Future<void> fetchEventsBySearch({
    String? searchQuery,
    EventSearchFilters? filters,
  }) async {
    if (searchQuery == null || searchQuery.trim().isEmpty) return;

    // Keep old results visible while loading
    _isLoading = true;
    notifyListeners();

    try {
      final queryParams = {
        "search": searchQuery.trim(),
        "limit": 20,
        ...?filters?.toMap(),
      };

      final results = await _eventRepository.fetchEventsBySearch(
        filters: queryParams,
      );

      //  Update only after API returns
      _eventsBySearch = results;
    } catch (e) {
      print("Error fetching events: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> fetchEventsByfilter({
    String? searchQuery,
    EventSearchFilters? filters,
  }) async {
    if (searchQuery == null || searchQuery.trim().isEmpty) return;

    // Keep old results visible while loading
    _isLoading = true;
    notifyListeners();

    try {
      final queryParams = {
        "search": searchQuery.trim(),
        "limit": 20,
        ...?filters?.toMap(),
      };

      final results = await _eventRepository.fetchEventsBySearch(
        filters: queryParams,
      );

      //  Update only after API returns
      _eventsByFilters = results;
    } catch (e) {
      print("Error fetching events: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new event
  //////////////////////////////////////////////////////////////////////////////
  Future<void> addEvent(EventModel event) async {
    _isLoading = true;
    notifyListeners();
    try {
      final newEvent = await _eventRepository.createEvent(event);
      _allEvents.add(newEvent);
    } catch (e) {
      print('Error creating event: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update an existing event
  //////////////////////////////////////////////////////////////////////////////
  Future<void> updateEvent(int id, EventModel event) async {
    _isLoading = true;
    notifyListeners();
    try {
      final updatedEvent = await _eventRepository.updateEvent(id, event);
      final index = _allEvents.indexWhere((e) => e.id == id);
      if (index != -1) _allEvents[index] = updatedEvent;
    } catch (e) {
      print('Error updating event: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Delete an event
  //////////////////////////////////////////////////////////////////////////////
  Future<void> deleteEvent(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _eventRepository.deleteEvent(id);
      _allEvents.removeWhere((e) => e.id == id);
    } catch (e) {
      print('Error deleting event: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  List<EventModel> _getEventsByCategory(String category) {
    List<EventModel> temp = List.from(_allEvents);

    if (category != "All") {
      temp = temp
          .where((e) => e.category?.toLowerCase() == category.toLowerCase())
          .toList();
    }

    return temp;
  }

  //////////////////////////////////////////////////////////////////////////////
  List<EventModel> _getUpcomingEvents() {
    final now = DateTime.now();
    final twoMonthsLater = DateTime(now.year, now.month + 2, now.day);

    return _allEvents.where((e) {
      final start = DateTime.tryParse(e.startDateTime);
      return start != null &&
          start.isAfter(now) &&
          start.isBefore(twoMonthsLater);
    }).toList();
  }

  //////////////////////////////////////////////////////////////////////////////
  List<EventModel> _getNearbyEvents(
    double latitude,
    double longitude,
    double radiusKm,
  ) {
    List<EventModel> temp = List.from(_allEvents);

    temp = temp.where((e) {
      if (e.latitude == null || e.longitude == null) return false;

      final distance = _calculateDistance(
        latitude,
        longitude,
        e.latitude!,
        e.longitude!,
      );

      return distance <= radiusKm;
    }).toList();
    return temp;
  }

  //////////////////////////////////////////////////////////////////////////////
  void clearSearch() {
    _eventsBySearch = [];
    _isLoading = false;
    notifyListeners();
  }

  //////////////////////////////////////////////////////////////////////////////
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const R = 6371;

    final dLat = (lat2 - lat1) * pi / 180;
    final dLon = (lon2 - lon1) * pi / 180;

    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1 * pi / 180) *
            cos(lat2 * pi / 180) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c;
  }
}
