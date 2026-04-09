import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:link/src/models/event_search_model.dart';
import 'package:provider/provider.dart';

import 'package:link/src/models/event_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/services/location_services.dart';

class Discover extends StatefulWidget {
  const Discover({super.key});

  @override
  State<Discover> createState() => _DiscoverState();
}

class _DiscoverState extends State<Discover> {
  final locationServices = LocationServices();

  GoogleMapController? mapController;

  LatLng? currentLatlng;

  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  Set<Circle> circles = {};

  Timer? _debounce;

  TravelMode currentMode = TravelMode.walking;

  String? distance;
  String? duration;

  // ---------------- LOCATION ----------------
  Future<LatLng> getCurrentPosition() async {
    final pos = await locationServices.requesttcurrentPosition();
    return LatLng(pos.latitude, pos.longitude);
  }

  // ---------------- ROUTE ----------------
  Future<void> getDirections(LatLng destination) async {
    if (currentLatlng == null) return;

    // clear old route
    setState(() {
      polylines.clear();
      distance = null;
      duration = null;
    });

    final result = await locationServices.getRoute(
      currentLatlng!,
      destination,
      currentMode,
    );

    if (result == null) return;

    final polyline = Polyline(
      polylineId: const PolylineId("route"),
      points: result.points,
      width: 5,
      color: Colors.blue,
    );

    setState(() {
      polylines.add(polyline);
      distance = result.distance;
      duration = result.duration;
    });

    _fitMapToPolyline(result.points);
  }

  void _fitMapToPolyline(List<LatLng> points) {
    if (points.isEmpty) return;

    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (var p in points) {
      minLat = min(minLat, p.latitude);
      maxLat = max(maxLat, p.latitude);
      minLng = min(minLng, p.longitude);
      maxLng = max(maxLng, p.longitude);
    }

    mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        50,
      ),
    );
  }

  // ---------------- MARKERS ----------------
  Future<void> loadMarkers() async {
    final provider = context.read<EventProvider>();
    final events = provider.eventsByFilters;

    final Set<Marker> newMarkers = {};

    for (var event in events) {
      if (event.latitude == null || event.longitude == null) continue;

      final latLng = LatLng(event.latitude!, event.longitude!);

      newMarkers.add(
        Marker(
          markerId: MarkerId(event.id.toString()),
          position: latLng,
          infoWindow: InfoWindow(title: event.title),
          onTap: () {
            showEventBottomSheet(event);
            getDirections(latLng);

            mapController?.animateCamera(
              CameraUpdate.newLatLngZoom(latLng, 15),
            );
          },
        ),
      );
    }

    // user marker
    if (currentLatlng != null) {
      newMarkers.add(
        Marker(
          markerId: const MarkerId("me"),
          position: currentLatlng!,
          infoWindow: const InfoWindow(title: "You are here"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueViolet,
          ),
        ),
      );
    }

    setState(() {
      markers = newMarkers;
    });
  }

  // ---------------- SEARCH ----------------
  void searchEvents(String query) {
  final provider = context.read<EventProvider>();

  if (_debounce?.isActive ?? false) _debounce!.cancel();

  _debounce = Timer(const Duration(milliseconds: 400), () async {

    setState(() {
      polylines.clear();
      distance = null;
      duration = null;
    });

    // EMPTY SEARCH = NEARBY EVENTS
    if (query.trim().isEmpty) {
      await provider.fetchEventsByfilter(
        searchQuery: "",
        filters: EventSearchFilters(
          lat: currentLatlng?.latitude,
          lng: currentLatlng?.longitude,
          radius: 100,
        ),
      );

      await loadMarkers();
      return;
    }

    // GLOBAL SEARCH
    await provider.fetchEventsByfilter(
      searchQuery: query,
      filters: null,
    );

    await loadMarkers();

    // move camera to first result
    final events = provider.eventsByFilters;
    if (events.isNotEmpty) {
      final first = events.first;

      if (first.latitude != null && first.longitude != null) {
        mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(
            LatLng(first.latitude!, first.longitude!),
            14,
          ),
        );
      }
    }
  });
}

  // ---------------- EVENT UI ----------------
  void showEventBottomSheet(EventModel event) {
    showModalBottomSheet(
      useRootNavigator: true,
      useSafeArea: true,
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 140),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (event.imageUrl != null)
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: _buildImage(event.imageUrl),
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                event.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold, 
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentMode = TravelMode.walking;
                      });
                      getDirections(LatLng(event.latitude!, event.longitude!));
                    },
                    child: const Text("Walk"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentMode = TravelMode.bicycling;
                      });
                      getDirections(LatLng(event.latitude!, event.longitude!));
                    },
                    child: const Text("Bike"),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ).then((_) {
      // clear route when sheet closes
      setState(() {
        // polylines.clear();
        // distance = null;
        // duration = null;
      });
    });
  }

  // ---------------- INIT ----------------
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<EventProvider>();

      final userLatLng = await getCurrentPosition();

      setState(() {
        currentLatlng = userLatLng;
      });

      await provider.fetchEventsByfilter();

      await loadMarkers();

      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: userLatLng, zoom: 13),
        ),
      );
    });
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(0, 0),
              zoom: 2,
            ),
            onMapCreated: (controller) {
              mapController = controller;
            },
            markers: markers,
            polylines: polylines,
            circles: circles,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,

            // tap map clears route
            onTap: (_) {
              setState(() {
                polylines.clear();
                distance = null;
                duration = null;
              });
            },
          ),

          // SEARCH
          Positioned(
            top: 60,
            left: 10,
            right: 10,
            child: SearchBar(
              hintText: "Search events...",
              onChanged: searchEvents,
              leading: const Icon(Icons.search),
            ),
          ),

          // ROUTE INFO
          if (distance != null && duration != null)
            Positioned(
              bottom: 120,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(blurRadius: 5)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Distance: $distance"),
                    Text("Time: $duration"),
                  ],
                ),
              ),
            ),

          // CLEAR ROUTE BUTTON
          if (polylines.isNotEmpty)
            Positioned(
              bottom: 170,
              right: 20,
              child: FloatingActionButton(
                onPressed: () {
                  setState(() {
                    polylines.clear();
                    distance = null;
                    duration = null;
                  });
                },
                child: const Icon(Icons.close),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}



Widget _buildImage(String? path) {
  if (path == null || path.isEmpty) {
    return Image.asset(
      "assets/party1.webp",
      fit: BoxFit.cover,
    );
  }

  // LOCAL FILE
  if (path.startsWith('/')) {
    return Image.file(
      File(path),
      fit: BoxFit.cover,
    );
  }

  // NETWORK IMAGE
  if (path.startsWith('http')) {
    return Image.network(
      path,
      fit: BoxFit.cover,
    );
  }

  // ASSET (fallback)
  return Image.asset(
    path,
    fit: BoxFit.cover,
  );
}