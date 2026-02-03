import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/pagination_utils.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/walkwing_calculator.dart';

enum HealthPermissionState {
  idle, // ยังไม่ได้เช็คสิทธิ์
  granted, // อ่าน steps ได้แล้ว
  canRequest, // ยังขอได้ (กด "เปิดสิทธิ์")
  needsSettings, // ต้องไปเปิดเอง (กด "ไปที่ตั้งค่า")
}

final List<HealthDataType> healthDataTypes = [HealthDataType.STEPS];

class HealthRepository {
  HealthRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;
  final Health _health = Health();

  bool allowManualRecord =
      dotenv.getBool('HEALTH_ALLOW_MANUAL_RECORD', fallback: false);
  final List<RecordingMethod> recordingMethodFilter = [
    RecordingMethod.manual,
    RecordingMethod.unknown,
  ];

  /// Initialize health service
  Future<void> initialize() async {
    await _health.isHealthConnectAvailable();
  }

  Future<HealthPermissionState> fetchHealthPermission() async {
    // 1) Android ต้องมี runtime permission บางตัวก่อน (ขึ้นกับเวอร์ชัน/อุปกรณ์)
    if (Platform.isAndroid) {
      final ar = await Permission.activityRecognition.status;
      if (ar.isPermanentlyDenied) {
        return HealthPermissionState.needsSettings;
      }
      if (!ar.isGranted) {
        final req = await Permission.activityRecognition.request();
        if (req.isPermanentlyDenied) {
          return HealthPermissionState.needsSettings;
        }
        if (!req.isGranted) {
          return HealthPermissionState.canRequest;
        }
      }
    }

    // 2) เช็คสิทธิ์ใน Health (HealthKit (iOS) / Health Connect (Android))
    final has = await _health.hasPermissions(healthDataTypes) ?? false;
    if (has) return HealthPermissionState.granted;

    // 3) ขอสิทธิ์
    final ok = await _health.requestAuthorization(healthDataTypes);
    if (ok) return HealthPermissionState.granted;

    // ถ้าขอแล้วไม่ให้พาไปหน้า “ไปที่ตั้งค่า”
    return HealthPermissionState.needsSettings;
  }

  Future<bool> requestHealthPermission(HealthPermissionState state) async {
    if (state == HealthPermissionState.canRequest) {
      final has = await _health.requestAuthorization(healthDataTypes);
      return has;
    } else if (state == HealthPermissionState.needsSettings) {
      await openAppSettings();
      return false;
    }
    return false;
  }

  /// Fetch total steps from mobile health data for a specific date range
  Future<Result<int>> fetchTotalSteps({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    var stepsPermission =
        await _health.hasPermissions(healthDataTypes) ?? false;
    if (!stepsPermission) {
      // check if permission is not granted, then request
      stepsPermission = await _health.requestAuthorization(healthDataTypes);
    }

    if (stepsPermission) {
      try {
        // Use provided dates or default to today (midnight to now)
        final now = DateTime.now();
        final start = startDate ?? DateTime(now.year, now.month, now.day);
        final end = endDate ?? now;

        var steps = 0;
        steps = await _health.getTotalStepsInInterval(
              start,
              end,
              includeManualEntry: allowManualRecord,
            ) ??
            0;

        logger.d('Fetched $steps steps from device, start: $start, end: $end');
        return Result.ok(steps);
      } catch (e) {
        logger.e('Error fetching steps from device: $e');
        return Result.error(Exception('Failed to fetch steps from device: $e'));
      }
    } else {
      logger.d('Health permission denied');
      return Result.error(Exception('Health permission denied'));
    }
  }

  /// Fetch total steps already claimed today from step transactions
  Future<Result<int>> fetchClaimedStepsToday({
    required String healthTrackerId,
  }) async {
    logger
        .t('Fetching claimed steps today for health tracker: $healthTrackerId');

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return fetchClaimedStepsForDate(
      healthTrackerId: healthTrackerId,
      start: today,
      end: tomorrow,
    );
  }

  /// Fetch claimed steps for a specific date range from step transactions
  Future<Result<int>> fetchClaimedStepsForDate({
    required String healthTrackerId,
    required DateTime start,
    required DateTime end,
  }) async {
    logger.t(
      'Fetching claimed steps for health tracker: $healthTrackerId from ${start.toIso8601String().split('T').first} to ${end.toIso8601String().split('T').first}',
    );

    final allTransactionsResult =
        await PaginationUtils.fetchAllPages<StepTransaction>(
      fetchPage: (page, size) =>
          _api.apiV1HealthsHealthTrackerIdTransactionsGet(
        healthTrackerId: healthTrackerId,
        startedDate: start.toIso8601String().split('T').first,
        endedDate: end.toIso8601String().split('T').first,
        page: page,
        size: size,
      ),
      extractItems: (response) {
        final body = response.body;
        if (body is CustomizedPageStepTransaction) {
          return body.items;
        }
        return <StepTransaction>[];
      },
    );

    switch (allTransactionsResult) {
      case Ok<List<StepTransaction>>():
        final transactions = allTransactionsResult.value;
        var totalClaimedSteps = 0;
        for (final tx in transactions) {
          if (tx.sourceId == 'claimed') {
            totalClaimedSteps += tx.steps;
          }
        }
        logger.d('Total claimed steps for date range: $totalClaimedSteps');
        return Result.ok(totalClaimedSteps);
      case Error<List<StepTransaction>>():
        return Result.error(allTransactionsResult.error);
    }
  }

  /// Fetch all step transactions for a given date range
  Future<Result<List<StepTransaction>>> fetchStepTransactions({
    required String healthTrackerId,
    required DateTime start,
    required DateTime end,
  }) async {
    logger.t(
      'Fetching step transactions for health tracker: $healthTrackerId from ${start.toIso8601String().split('T').first} to ${end.toIso8601String().split('T').first}',
    );

    final allTransactionsResult =
        await PaginationUtils.fetchAllPages<StepTransaction>(
      fetchPage: (page, size) =>
          _api.apiV1HealthsHealthTrackerIdTransactionsGet(
        healthTrackerId: healthTrackerId,
        startedDate: start.toIso8601String().split('T').first,
        endedDate: end.toIso8601String().split('T').first,
        page: page,
        size: size,
      ),
      extractItems: (response) {
        final body = response.body;
        if (body is CustomizedPageStepTransaction) {
          return body.items;
        }
        return <StepTransaction>[];
      },
    );

    return allTransactionsResult;
  }

  /// Fetch daily step transactions with pagination
  Future<Result<CustomizedPageDailyStepTransaction>> fetchDailyStepTransactions({
    required String healthTrackerId,
    DateTime? startDate,
    DateTime? endDate,
    int page = 1,
  }) async {
    logger.t(
      'Fetching daily step transactions for health tracker: $healthTrackerId, page: $page',
    );

    try {
      final response =
          await _api.apiV1HealthsHealthTrackerIdTransactionsDailyGet(
        healthTrackerId: healthTrackerId,
        page: page,
        startedDate: startDate?.toIso8601String().split('T').first,
        endedDate: endDate?.toIso8601String().split('T').first,
      );

      if (response.isSuccessful && response.body != null) {
        logger.d(
          'Fetched ${response.body!.items.length} daily transactions, total: ${response.body!.total}, pages: ${response.body!.pages}',
        );
        return Result.ok(response.body!);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching daily step transactions', error: e);
      return Result.error(Exception('Failed to fetch daily step transactions: $e'));
    }
  }

  /// Calculate unclaimed steps available for claiming today
  Future<Result<int>> calculateUnclaimedSteps({
    required String healthTrackerId,
  }) async {
    final totalStepsResult = await fetchTotalSteps();
    final totalSteps = switch (totalStepsResult) {
      Ok<int>() => totalStepsResult.value,
      Error<int>() => 0,
    };

    logger
        .t('Calculating unclaimed steps for health tracker: $healthTrackerId');

    final claimedStepsResult = await fetchClaimedStepsToday(
      healthTrackerId: healthTrackerId,
    );

    switch (claimedStepsResult) {
      case Ok<int>():
        final claimedSteps = claimedStepsResult.value;
        final unclaimedSteps = totalSteps - claimedSteps;
        final result = unclaimedSteps < 0 ? 0 : unclaimedSteps;

        logger.d(
          'Unclaimed steps: $result (total: $totalSteps, claimed: $claimedSteps)',
        );
        return Result.ok(result);
      case Error<int>():
        return Result.error(claimedStepsResult.error);
    }
  }

  /// Claim points by creating a health transaction
  Future<Result<int>> claimPoints({
    required String healthTrackerId,
    required int steps,
    required double speed,
    required String sourceId,
    required DateTime startedDate,
    required DateTime endedDate,
  }) async {
    try {
      logger.t(
        'Claiming points: $steps steps for health tracker: $healthTrackerId',
      );
      final claimableSteps = WalkwingCalculator.calculateClaimableSteps(steps);

      final body = CreateStepTransaction(
        steps: claimableSteps,
        speed: speed,
        sourceId: sourceId,
        startedDate: startedDate,
        endedDate: endedDate,
      );

      final response = await _api.apiV1HealthsHealthTrackerIdTransactionsPost(
        healthTrackerId: healthTrackerId,
        body: body,
      );

      if (response.isSuccessful && response.body != null) {
        // Calculate points based on steps (same logic as HomeController)
        final points = _calculatePointsFromSteps(steps);
        logger.d(
          'Points claimed successfully: $points points for $steps steps',
        );
        return Result.ok(points);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error claiming points', error: e);
      return Result.error(Exception('Failed to claim points: $e'));
    }
  }

  int _calculatePointsFromSteps(int steps) {
    return WalkwingCalculator.calculateWWPoints(steps);
  }
}
