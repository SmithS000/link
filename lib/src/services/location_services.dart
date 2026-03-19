import 'package:geolocator/geolocator.dart';
import 'package:link/src/models/enent_model.dart';

class LocationServices {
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
 

  


}
