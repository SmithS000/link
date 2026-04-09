import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

  import 'package:flutter_polyline_points/flutter_polyline_points.dart';


class LocationServices {
  // final String googleApiKey = "AIzaSyCwDuS-MjXgtzxBnIo0vWkaivdXQYHBBXM";




  Future<Position> requesttcurrentPosition() async {
    bool serverAvailable;
    LocationPermission permission;

    serverAvailable = await Geolocator.isLocationServiceEnabled();

    if (!serverAvailable) {
      throw Exception("Location services are disabled");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        throw Exception("Location permissions are denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        "Location Permission are denied. Please enable in settings",
      );
    }
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }





  final PolylinePoints _polylinePoints = PolylinePoints(apiKey: "AIzaSyCwDuS-MjXgtzxBnIo0vWkaivdXQYHBBXM");

  Future<RouteResult?> getRoute(
    LatLng origin,
    LatLng destination,
    TravelMode mode,
  ) async {
    try {
      final PolylineResult result =
          await _polylinePoints.getRouteBetweenCoordinates(
        request:  PolylineRequest(
          origin:   PointLatLng(origin.latitude, origin.longitude),
          destination: PointLatLng(destination.latitude, destination.longitude),
          mode: TravelMode.driving,
        )
      );

      if (result.points.isEmpty) return null;

      final points = result.points
          .map((p) => LatLng(p.latitude, p.longitude))
          .toList();

      return RouteResult(
        points: points,
        distance: result.distanceTexts.toString(),
        duration: result.durationTexts.toString()
      );
    } catch (e) {
      debugPrint("Route error: $e");
      return null;
    }
  }

  /// ---------------- CURRENT POSITION ----------------
  Future<LatLng> getCurrentPosition() async {
    // Replace with geolocator implementation
    throw UnimplementedError("Implement using geolocator package");
  }
}

 



class RouteResult {
  final List<LatLng> points;
  final String distance;
  final String duration;

  RouteResult({
    required this.points,
    required this.distance,
    required this.duration,
  });
}


