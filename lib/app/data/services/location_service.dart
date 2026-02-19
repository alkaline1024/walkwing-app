import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<PermissionStatus> checkLocationPermission() async {
    final status = await Permission.locationWhenInUse.status;
    return status;
  }

  Future<PermissionStatus> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.request();
    if (status.isGranted) {
      print('Location permission granted');
    } else if (status.isDenied) {
      print('Location permission denied');
    } else if (status.isPermanentlyDenied) {
      print(
          'Location permission permanently denied: open app settings to grant permission');
      openAppSettings();
    }
    return status;
  }

  Future<Position?> requestAndGetLocation() async {
    // ขอ permission
    final status = await requestLocationPermission();

    print('Location permission status: $status');
    if (!status.isGranted) {
      print('Location: permission not granted');
      return null;
    }

    // เช็คว่าเปิด GPS ไหม
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location: service disabled');
      return null;
    }

    // ดึงตำแหน่ง
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  Future<Position?> getCurrentLocationOnly() async {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }
}
