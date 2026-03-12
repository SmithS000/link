import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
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

  Future<void> getCurrentPosition() async {
    final position = await locationServices.requesttcurrentPosition();

    final LatLng userPosition = LatLng(position.latitude, position.longitude);

    setState(() {
      currentLatlng = userPosition;
    });

    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: userPosition, zoom: 14),
      ),
    );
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
                } catch (e) {
                  print("error $e");
                }
              },
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              markers: currentLatlng != null
                  ? {Marker(markerId: MarkerId("Me"), position: currentLatlng!)}
                  : {},
            ),

            Positioned(
              top:  60,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SearchBar(
                  hintText: "Search for events...",
                  leading: Icon(Icons.search),
                  onChanged: (value) {
                    //add location function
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
