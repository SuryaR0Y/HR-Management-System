import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Map<String, dynamic>?> getCurrentLocation() async {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null;
    }
    // Check and request location permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }
    // Get the current position
    try {
      Position? position = await Geolocator.getLastKnownPosition();

      position ??= await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 10),
      );

      List<Placemark> place =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      final address = [
        place.first.name,
        place.first.subLocality,
        place.first.locality,
        place.first.postalCode,
        place.first.administrativeArea,
        place.first.country
      ].join(',');

      return {
        "lat": position.latitude,
        "long": position.longitude,
        'address': address,
      };
    } catch (e) {
      throw e.toString();
    }
  }
}
