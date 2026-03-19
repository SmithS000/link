
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/services/location_services.dart';
import 'package:provider/provider.dart';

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

  Future<void> getCurrentPosition() async {
    final position = await locationServices.requesttcurrentPosition();

    final LatLng userPosition = LatLng(position.latitude, position.longitude);

    setState(() {
      currentLatlng = userPosition;
    });

    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: userPosition, zoom: 10),
      ),
    );
  }

  //create a load marker function
  Future<void> loadMarkers() async {
    final events = Provider.of<EventProvider>(context, listen: false).events;

    setState(() {
      markers = events.map((event) {
        return Marker(
          markerId: MarkerId(event.title),
          position: LatLng(event.latitude ?? 0, event.longitude ?? 0),
          infoWindow: InfoWindow(title: event.title),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        );
      }).toSet();

      if (currentLatlng != null) {
        markers.add(
          Marker(
            markerId: MarkerId("current_location"),
            position: currentLatlng!,
            infoWindow: InfoWindow(title: "you are here"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueViolet,
            ),
          ),
        );
      }
    });

    markers.add(
      Marker(
        markerId: MarkerId("current_location"),
        position: currentLatlng!,
        infoWindow: InfoWindow(title: "you are here"),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
      ),
    );
  }

  void searchEvents(String query) {
    final events = Provider.of<EventProvider>(context, listen: false).events;

    final result = events.where((event) {
      return event.title.toLowerCase().contains(query.toLowerCase());
    });

    if (result.isNotEmpty) {
      final event = result.first;

      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(event.latitude!, event.longitude!),
            zoom: 15,
          ),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<EventProvider>();

      await provider.fetchEvents(); // fetch events from API
      await getCurrentPosition(); // get user location
      await loadMarkers(); // create markers
    });
  }

  @override
  Widget build(BuildContext context) {
    final _color = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        body: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(0, 0),
                zoom: 2,
              ),

              onMapCreated: (controller) async {
                mapController = controller;
                try {
                  await getCurrentPosition();
                  await loadMarkers();
                } catch (e) {
                  print("error $e");
                }
              },
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              markers: markers,
              
            ),

            Positioned(
              top: 60,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SearchBar(
                  hintText: "Search for events...",
                  leading: Icon(Icons.search),
                  onChanged: (value) {
                    //add location function
                    searchEvents(value);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
