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
  final submissionError = RxnString();

  void onQRViewCreated(QRViewController controller) {
    qrController = controller;
    _scanSub = controller.scannedDataStream.listen((barcode) async {
      if (!isScanning.value) return;
      _onQrScanned(barcode);
    });
    // Init "Stop/Pause" state
    controller.pauseCamera();
  }

  Future<void> startScan() async {
    if (qrController == null) return;
    if (isScanning.value) return;

    isScanning.value = true;
    _isQrProcessing = false;

    await qrController!.resumeCamera();
  }

  Future<void> stopScan() async {
    if (qrController == null) return;
    if (!isScanning.value) return;

    isScanning.value = false;

    await qrController!.pauseCamera();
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

  Future<void> checkLocationPermission() async {
    try {
      final status = await _locationService.checkLocationPermission();
      print('Current location permission status: $status');
      if (status.isGranted) {
        locationPermissionGranted.value = true;
      } else {
        locationPermissionGranted.value = false;
      }
    } catch (e) {
      print('Error checking location permission: $e');
      locationPermissionGranted.value = false;
    }
  }

  Future<void> requestLocationPermission() async {
    isRequestingLocation.value = true;
    try {
      final status = await _locationService.requestLocationPermission();
      print('Location permission status: $status');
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
    checkLocationPermission();
  }

  @override
  void onClose() {
    _scanSub?.cancel();
    qrController?.dispose();
    super.onClose();
  }

  Future<void> loadData() async {
    await _fetchMission();
  }

  Future<void> _fetchMission() async {
    isLoadingMission.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissionById(
        campaignId,
        missionId,
      );
      switch (result) {
        case Ok():
          this.mission.value = CampaignMissionModel.fromApiModel(result.value);
        case Error():
          missionError.value = 'Failed to load mission: ${result.error}';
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
    submissionError.value = null;
    try {
      print('Scanned QR Code: $code');
      // ขอ location ปัจจุบัน
      await stopScan();
      final position = await _locationService.getCurrentLocationOnly();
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
          // ออกจากหน้าสแกนหลังสแกนสำเร็จ
          Get.back(result: true);
          Get.snackbar(
            'Success',
            'QR code scanned successfully!',
            snackPosition: SnackPosition.BOTTOM,
          );
        case Error():
          final errorString = result.error.toString();
          String errorMessage = '$errorString';

          if (errorString.contains('Campaign not found or not available')) {
            errorMessage = 'Mission not found.';
          } else if (errorString
              .contains('Campaign mission not found or not available')) {
            errorMessage = 'Mission not found.';
          } else if (errorString
              .contains('Campaign closed or not yet started')) {
            errorMessage = 'Campaign is not active.';
          } else if (errorString.contains('User has not joined the campaign')) {
            errorMessage = 'You have not joined this campaign.';
          } else if (errorString
              .contains('Campaign mission already completed')) {
            errorMessage = 'This mission has already been completed.';
          } else if (errorString.contains('Invalid or inactive QR location')) {
            errorMessage = 'The QR code location is invalid or inactive.';
          } else if (errorString
              .contains('QR code does not match the campaign mission')) {
            errorMessage = 'The scanned QR code does not match this mission.';
          } else if (errorString
              .contains('User is not within the QR location radius')) {
            errorMessage =
                'You are not within the required location radius to scan this QR code.';
          }
          Get.snackbar(
            'Scan Error',
            errorMessage,
            snackPosition: SnackPosition.BOTTOM,
          );
          submissionError.value = errorMessage;
      }
    } catch (e) {
      print('Scan handler error: $e');
      Get.snackbar(
        'Scan Error',
        'An unexpected error occurred while processing the scanned QR code.',
        snackPosition: SnackPosition.BOTTOM,
      );
      submissionError.value = 'An unexpected error occurred.';
    } finally {
      // ปล่อยให้สแกนต่อได้ หลังจากรอการประมวลผลเสร็จสิ้น
      _isQrProcessing = false;
      isSubmitting.value = false;
      startScan();
    }
  }
}
