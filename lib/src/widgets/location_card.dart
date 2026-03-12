import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:link/src/models/enent_model.dart';

class LocationCard extends StatelessWidget {
  final EventModel event;

  const LocationCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);


    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: size.height/6,
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), 
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: 2,
            blurStyle:BlurStyle.normal,
            color: Colors.black, 
          )
        ]
        ),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(16),
          child: SizedBox(
            height: size.height/4,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(event.latitude ?? 0, event.longitude ?? 0),
                zoom: 0
              ),
            ),
          ),
        ),
      ),
    );
  }
}
