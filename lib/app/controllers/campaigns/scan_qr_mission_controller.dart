import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/services/location_service.dart';
import 'package:walkwing/app/utils/result.dart';

class ScanQrMissionController extends GetxController {
  ScanQrMissionController(
      {required CampaignRepository campaignRepository,
      required LocationService locationService})
      : _campaignRepository = campaignRepository,
        _locationService = locationService;

  final CampaignRepository _campaignRepository;
  final LocationService _locationService;

  final mission = (Get.arguments as CampaignMissionModel).obs;
  final String campaignId = Get.parameters['campaignId'] ?? '';
  final String missionId = Get.parameters['missionId'] ?? '';

  final isLoadingMission = false.obs;
  final missionError = RxnString();

  // Location
  final isRequestingLocation = false.obs;
  final locationPermissionGranted = false.obs;

  // QR Code Scanner
  QRViewController? qrController;
  GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  StreamSubscription<Barcode>? _scanSub;
  final isScanning = false.obs;
  bool _isQrProcessing = false;

  final isSubmitting = false.obs;

  void onQRViewCreated(QRViewController controller) {
    qrController = controller;
    // Init "Stop/Pause" state
    controller.pauseCamera();
  }

  Future<void> startScan() async {
    final ctrl = qrController;
    if (ctrl == null) return;
    if (isScanning.value) return;

    isScanning.value = true;
    _isQrProcessing = false;

    await ctrl.resumeCamera();

    _scanSub?.cancel();
    _scanSub = ctrl.scannedDataStream.listen((barcode) async {
      _onQrScanned(barcode);
    });
  }

  Future<void> stopScan() async {
    final ctrl = qrController;
    if (ctrl == null) return;
    if (!isScanning.value) return;

    isScanning.value = false;

    await ctrl.pauseCamera();
    await _scanSub?.cancel();
    _scanSub = null;
  }

  Future<void> toggleFlash() async {
    if (qrController == null) return;

    try {
      final isOn = await qrController!.getFlashStatus() ?? false;
      if (isOn) {
        await qrController!.toggleFlash();
      } else {
        await qrController!.toggleFlash();
      }
    } catch (e) {
      print('Error toggling flash: $e');
    }
  }

  Future<void> requestLocationPermission() async {
    isRequestingLocation.value = true;
    try {
      final status = await Permission.location.request();
      if (status.isGranted) {
        locationPermissionGranted.value = true;
      } else {
        locationPermissionGranted.value = false;
      }
    } catch (e) {
      print('Error requesting location permission: $e');
      locationPermissionGranted.value = false;
    } finally {
      isRequestingLocation.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
    requestLocationPermission();
  }

  @override
  void onClose() {
    stopScan();
    qrController?.dispose();
    qrController = null;
    super.onClose();
  }

  Future<void> loadData() async {
    await _fetchMission();
  }

  Future<void> _fetchMission() async {
    isLoadingMission.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissionById(
          campaignId, missionId);
      switch (result) {
        case Ok():
          this.mission.value = CampaignMissionModel.fromApiModel(result.value);
        case Error():
          missionError.value = result.error.toString();
      }
    } catch (e) {
      print('Error fetching mission: $e');
    } finally {
      isLoadingMission.value = false;
    }
  }

  Future<void> _onQrScanned(Barcode barcode) async {
    final code = barcode.code;
    if (code == null || code.isEmpty) return;

    // ป้องกันการสแกนซ้ำหลายครั้ง
    if (_isQrProcessing) return;
    _isQrProcessing = true;

    isSubmitting.value = true;
    try {
      print('Scanned QR Code: $code');
      // ขอ location ปัจจุบัน
      await stopScan();
      final position = await _locationService.requestAndGetLocation();
      if (position == null) {
        Get.snackbar(
          'Location Error',
          'Unable to get current location. Please ensure location services are enabled and permission is granted.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      final result = await _campaignRepository.submitScanQrMission(
        campaignId: campaignId,
        missionId: missionId,
        qrCode: code,
        latitude: position.latitude,
        longitude: position.longitude,
      );
      switch (result) {
        case Ok():
          Get.snackbar(
            'Success',
            'QR code scanned successfully!',
            snackPosition: SnackPosition.BOTTOM,
          );
          // ออกจากหน้าสแกนหลังสแกนสำเร็จ
          Get.back(result: true);
        case Error():
          Get.snackbar(
            'Scan Error',
            result.error.toString(),
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      print('Scan handler error: $e');
      Get.snackbar(
        'Scan Error',
        'An unexpected error occurred while processing the scanned QR code.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      // ปล่อยให้สแกนต่อได้ หลังจากรอการประมวลผลเสร็จสิ้น
      await startScan();
      _isQrProcessing = false;
      isSubmitting.value = false;
    }
  }
}
