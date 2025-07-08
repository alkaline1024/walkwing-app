import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:walkwing/app/utils/logger.dart';

class HealthController extends GetxController {
  final _health = Health();
  final RxInt totalSteps = 0.obs;
  final List<HealthDataType> types = [HealthDataType.STEPS];
  bool allowManualRecord =
      dotenv.getBool('HEALTH_ALLOW_MANUAL_RECORD', fallback: false);
  final List<RecordingMethod> recordingMethodFilter = [
    RecordingMethod.manual,
    RecordingMethod.unknown,
  ];

  @override
  Future<void> onInit() async {
    super.onInit();
    await _health.configure();
  }

  Future<void> fetchTotalSteps() async {
    var stepsPermission = await _health.hasPermissions(types) ?? false;
    if (!stepsPermission) {
      // check if permission is not granted, then request
      stepsPermission = await _health.requestAuthorization(types);
    }
    // logger.d('Health permission requested: $stepsPermission');
    if (stepsPermission) {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      try {
        var steps = 0;
        if (Platform.isIOS) {
          steps = await _health.getTotalStepsInInterval(
                midnight,
                now,
                // work only on IOS, have issue on android
                includeManualEntry: allowManualRecord,
              ) ??
              0;
        } else if (Platform.isAndroid) {
          steps =
              await _getStepsWithFilter(midnight, now, recordingMethodFilter);
        }
        logger.d('totalSteps: $steps');
        totalSteps.value = steps;
      } catch (e) {
        logger.d('Error fetching steps: $e');
        totalSteps.value = 0;
      }
    } else {
      logger.d('Permission denied');
      totalSteps.value = 0;
    }
  }

  // for Android, manual get by types
  Future<int> _getStepsWithFilter(
    DateTime startTime,
    DateTime endTime,
    List<RecordingMethod> filter,
  ) async {
    try {
      var dataPoints = await _health.getHealthDataFromTypes(
        types: [HealthDataType.STEPS],
        startTime: startTime,
        endTime: endTime,
        recordingMethodsToFilter: !allowManualRecord ? filter : [],
      );
      dataPoints = _health.removeDuplicates(dataPoints);
      var steps = 0;
      for (final point in dataPoints) {
        if (point.type == HealthDataType.STEPS) {
          final valueJson = point.value.toJson();
          if (valueJson.containsKey('numericValue')) {
            steps += (valueJson['numericValue'] as double).toInt();
          }
        }
      }
      return steps;
    } catch (e) {
      logger.d('Error fetching steps: $e');
      return 0;
    }
  }
}
