import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationModel {
  Position? position;
  String? address;

  LocationModel(this.position, this.address);
}

class LocationTracker {
  LocationTracker._privateConstructor();

  static final LocationTracker _instance = LocationTracker._privateConstructor();
  static LocationTracker get instance => _instance;

  Position? _lastPosition;
  String? _lastAddress;

  Position? get lastPosition => _lastPosition;
  String? get lastAddress => _lastAddress;

  final StreamController<LocationModel> _positionStreamController = StreamController.broadcast();
  Stream<LocationModel> get positionStream => _positionStreamController.stream;

  StreamSubscription<Position>? _positionSubscription;

  Function(Position position, String address)? _onLocationUpdate;
  Function(String error)? _onError;

  /// Start real-time GPS tracking
  void startTracking({
    required Function(Position position, String address) onLocationUpdate,
    required Function(String error) onError,
  }) async {
    _onLocationUpdate = onLocationUpdate;
    _onError = onError;

    await _ensurePermission(onError);

    _positionSubscription?.cancel();
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // meters
      ),
    ).listen((position) {
      _reverseGeocode(position);
    });
  }

  /// Stop GPS tracking
  void stopTracking() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  /// One-time current location fetch
  Future<void> fetchCurrentLocation({
    required Function(Position position, String address) onResult,
    required Function(String error) onError,
  }) async {
    try {
      await _ensurePermission(onError);

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final address = _buildAddressFromPlacemark(placemarks.first);
        _lastPosition = position;
        _lastAddress = cleanAddress(address);
        final model = LocationModel(_lastPosition, _lastAddress);
        _positionStreamController.add(model);
        onResult(position, _lastAddress!);
      } else {
        onError("Unable to get placemark");
      }
    } catch (e) {
      onError("Failed to fetch current location: $e");
    }
  }

  Future<void> _ensurePermission(Function(String) onError) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
      onError('Location permission denied');
    }
    return;
  }

  Future<void> _reverseGeocode(Position position) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      final address = _buildAddressFromPlacemark(placemarks.first);

      _lastPosition = position;
      _lastAddress = cleanAddress(address);
      final model = LocationModel(_lastPosition, _lastAddress);
      _positionStreamController.add(model);
      _onLocationUpdate?.call(position, _lastAddress!);
    } catch (e) {
      _onError?.call("Reverse geocoding failed: $e");
    }
  }

  String _buildAddressFromPlacemark(Placemark place) {
    return [
      place.name,
      place.thoroughfare,
      place.subThoroughfare,
      place.subLocality,
      place.locality,
      place.subAdministrativeArea,
      place.administrativeArea,
      place.postalCode,
      place.country,
    ]
        .where((part) => part != null && part.trim().isNotEmpty)
        .map((part) => part!.trim())
        .join(', ');
  }

  String cleanAddress(String address) {
    String sanitized = address.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), ' ');
    return sanitized.replaceAll(RegExp(r'\s+'), ' ').trim();
  }


  Future<String> fetchAddress(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates((latitude), (longitude));
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Building a complete address
        String address = '';

        if (place.name != null && place.name!.isNotEmpty) {
          address += '${place.name}, ';
        }

        if (place.thoroughfare != null && place.thoroughfare!.isNotEmpty) {
          address += place.thoroughfare!;
          if (place.subThoroughfare != null &&
              place.subThoroughfare!.isNotEmpty) {
            address += ' ${place.subThoroughfare!}';
          }
          address += ', ';
        }

        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          address += '${place.subLocality}, ';
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          address += '${place.locality}, ';
        }

        if (place.subAdministrativeArea != null &&
            place.subAdministrativeArea!.isNotEmpty) {
          address += '${place.subAdministrativeArea}, ';
        }
        if (place.administrativeArea != null &&
            place.administrativeArea!.isNotEmpty) {
          address += '${place.administrativeArea}, ';
        }

        if (place.postalCode != null && place.postalCode!.isNotEmpty) {
          address += '${place.postalCode}, ';
        }

        if (place.country != null && place.country!.isNotEmpty) {
          address += place.country.toString();
        }

        // Remove any trailing comma and space
        // print("address =$address");
        return address.replaceAll(RegExp(r', $'), '');
      } else {
        return 'Unknown Address';
      }
    } catch (e) {
      throw Exception();
    }
  }
}