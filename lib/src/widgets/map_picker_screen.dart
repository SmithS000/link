import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

class MapPickerScreen extends StatefulWidget {
  const MapPickerScreen({super.key});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  LatLng _selected = const LatLng(18.0179, -76.8099); 
  String _address = "Tap on the map to pick a location";
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _updateAddress(_selected);
  }

  Future<void> _updateAddress(LatLng position) async {
    setState(() => _loading = true);

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        String formatted = [
          place.name,
          place.street,
          place.locality,
          place.administrativeArea,
          place.country
        ].where((e) => e != null && e.isNotEmpty).join(", ");

        setState(() {
          _address = formatted;
        });
      } else {
        setState(() => _address = "Unknown location");
      }
    } catch (e) {
      setState(() => _address = "Failed to get address");
    }

    setState(() => _loading = false);
  }

  void _onMapTap(LatLng position) async {
    setState(() => _selected = position);
    await _updateAddress(position);
  }

  void _confirmSelection() {
    Navigator.pop(context, {
      "lat": _selected.latitude,
      "lng": _selected.longitude,
      "address": _address,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pick Location"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _confirmSelection,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _selected,
                zoom: 14,
              ),
              onTap: _onMapTap,
              markers: {
                Marker(
                  markerId: const MarkerId("selected"),
                  position: _selected,
                ),
              },
            ),
        
            /// 🔹 Address Display Card
            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 8,
                      color: Colors.black26,
                    ),
                  ],
                ),
                child: _loading
                    ? const Row(
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          SizedBox(width: 10),
                          Text("Fetching address..."),
                        ],
                      )
                    : Text(
                        _address,
                        style: const TextStyle(fontSize: 14),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}