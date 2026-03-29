import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart' as geo;
import '../error/exceptions.dart';

/// Service for handling GPS location and geocoding
class LocationService {
  /// Check and request location permission
  Future<LocationPermission> checkPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Try to enable location services
      serviceEnabled = await Geolocator.openLocationSettings();
      if (!serviceEnabled) {
        throw const LocationException(
            message:
                'Location services are disabled. Please enable them in settings.');
      }
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const LocationException(
            message: 'Location permission was denied by the user.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Open app settings instead of just throwing error
      await Geolocator.openAppSettings();
      throw const LocationException(
          message:
              'Location permissions are permanently denied. Please enable them in app settings.');
    }

    return permission;
  }

  /// Get current GPS position
  Future<Position> getCurrentPosition() async {
    await checkPermission();
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      ).timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          throw const LocationException(
            message: 'Location request timed out. Please try again.',
          );
        },
      );
    } catch (e) {
      if (e is LocationException) rethrow;
      throw LocationException(message: 'Failed to get location: $e');
    }
  }

  /// Reverse geocode coordinates to a place name
  Future<String> getCityFromCoordinates(double lat, double lon) async {
    try {
      final placemarks = await geo.placemarkFromCoordinates(lat, lon);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return place.locality ??
            place.subAdministrativeArea ??
            place.administrativeArea ??
            'Unknown';
      }
      return 'Unknown';
    } catch (e) {
      throw LocationException(message: 'Failed to get city name: $e');
    }
  }

  /// Get coordinates from a city name
  Future<({double lat, double lon, String displayName})> getCoordinatesFromCity(
      String cityName) async {
    try {
      final locations = await geo.locationFromAddress(cityName);
      if (locations.isNotEmpty) {
        final loc = locations.first;
        // Try to get a better display name via reverse geocoding
        String displayName = cityName;
        try {
          final placemarks =
              await geo.placemarkFromCoordinates(loc.latitude, loc.longitude);
          if (placemarks.isNotEmpty) {
            final place = placemarks.first;
            displayName = place.locality ?? cityName;
          }
        } catch (_) {}

        return (
          lat: loc.latitude,
          lon: loc.longitude,
          displayName: displayName,
        );
      }
      throw const LocationException(message: 'No locations found');
    } catch (e) {
      if (e is LocationException) rethrow;
      throw LocationException(message: 'Error geocoding city: $e');
    }
  }

  /// Check if location permission is granted
  Future<bool> isPermissionGranted() async {
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }
}
