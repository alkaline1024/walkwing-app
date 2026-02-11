import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<PermissionStatus> checkLocationPermission() async {
    final status = await Permission.location.status;
    return status;
  }

  Future<PermissionStatus> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status;
  }

  Future<Position?> requestAndGetLocation() async {
    // ขอ permission
    final status = await requestLocationPermission();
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
}
