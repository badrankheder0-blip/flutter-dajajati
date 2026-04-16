import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Returns the user's current location, or `null` if permission or service is denied.
  Future<Position?> getCurrentLocation() async {
    // Check if location services are enabled
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw ApiError(
        ApiErrorType.custom,
        message: AppStrings.pleaseEnableLocationService,
      );
    }

    // Check and request permission if needed
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw ApiError(
        ApiErrorType.custom,
        message: AppStrings.pleaseEnableLocationPermission,
      );
    }

    // Return the current position with high accuracy
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 25,
      ),
    );
  }

  static Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(distanceFilter: 100),
    );
  }
}
