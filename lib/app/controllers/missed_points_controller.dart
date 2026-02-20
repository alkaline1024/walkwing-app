import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/walkwing_calculator.dart';

class MissedPointsController extends GetxController {
  MissedPointsController({
    required UserRepository userRepository,
    required HealthRepository healthRepository,
    required GetStorageService getStorageService,
  })  : _userRepository = userRepository,
        _healthRepository = healthRepository,
        _getStorageService = getStorageService;

  final UserRepository _userRepository;
  final HealthRepository _healthRepository;
  final GetStorageService _getStorageService;

  final RxList<StepTransactions> missedDays = <StepTransactions>[].obs;
  final RxBool isLoading = false.obs;

  /// Returns true if there are any missed days that can be claimed
  bool get hasClaimablePoints => missedDays.any((day) => day.canClaim);

  /// Fetches the user's missed days (up to the last 3 days) for which points
  /// can be claimed.
  ///
  /// For each of the last 3 days (excluding today), this method:
  /// - Retrieves the total steps walked from the health repository.
  /// - If no steps were walked, marks the day as not claimable.
  /// - Otherwise, fetches the number of steps already claimed for that day.
  /// - Calculates unclaimed steps and the corresponding WW points.
  /// - Determines if the day is claimable (i.e., if there are unclaimed points).
  /// - Adds a [StepTransactions] entry for each day, indicating its claim
  /// status and point value.
  ///
  /// The results are stored in [missedDays], and [isLoading]
  /// is used to indicate loading state.
  Future<void> fetchMissedDays() async {
    isLoading.value = true;
    try {
      final now = DateTime.now();
      final days = <StepTransactions>[];
      final healthTrackerId = _userRepository.user?.healthTracker ?? '';

      for (var i = 1; i <= 3; i++) {
        final day = now.subtract(Duration(days: i));
        final start = DateTime(day.year, day.month, day.day);
        final end = start
            .add(const Duration(days: 1))
            .subtract(const Duration(milliseconds: 1));

        final claimedTransaction =
            _getStorageService.hasClaimedTransaction(start, end);
        if (claimedTransaction == true) {
          days.add(
            StepTransactions(
              date: start,
              steps: 0,
              unclaimedSteps: 0,
              canClaim: false,
              claimed: true,
              points: 0,
              carbonPoints: 0.0,
            ),
          );
          continue;
        }

        final healthStepsResult = await _fetchStepsForDate(start, end);
        final healthSteps = switch (healthStepsResult) {
          Ok<int>() => healthStepsResult.value,
          Error<int>() => 0,
        };

        // If no steps were walked, mark as not claimable.
        if (healthSteps <= 0) {
          days.add(
            StepTransactions(
              date: start,
              steps: healthSteps,
              unclaimedSteps: 0,
              canClaim: false,
              claimed: false,
              points: 0,
              carbonPoints: 0.0,
            ),
          );
          continue;
        }

        final claimedStepsResult = await _fetchClaimedStepsForDate(
          healthTrackerId: healthTrackerId,
          start: start,
          end: end,
        );
        final claimedSteps = switch (claimedStepsResult) {
          Ok<int>() => claimedStepsResult.value,
          Error<int>() => 0,
        };

        final unclaimedSteps = healthSteps - claimedSteps;
        // divide by 2 for missed days (50% reduction)
        final unclaimedPoints =
            WalkwingCalculator.calculateWWPoints(unclaimedSteps) ~/ 2;
        // Calculate carbon points with 50% reduction for backdated claims
        final unclaimedCarbonPoints =
            WalkwingCalculator.calculateCarbonPointsFromSteps(unclaimedSteps) / 2;
        final canClaim = unclaimedPoints > 0;
        final claimed = unclaimedPoints <= 0;
        var points = 0;
        var carbonPoints = 0.0;
        if (canClaim) {
          points = unclaimedPoints;
          carbonPoints = unclaimedCarbonPoints;
        } else {
          points = WalkwingCalculator.calculateWWPoints(healthSteps) ~/ 2;
          carbonPoints =
              WalkwingCalculator.calculateCarbonPointsFromSteps(healthSteps) / 2;
        }
        logger.d('Day start: ${DateFormat('yyyy-MM-dd').format(start)} '
            ', end: ${DateFormat('yyyy-MM-dd').format(end)} '
            'health=$healthSteps, claimedSteps=$claimedSteps, '
            'unclaimedPoints=$unclaimedPoints, '
            'unclaimedCarbonPoints=$unclaimedCarbonPoints, '
            'unclaimedSteps=$unclaimedSteps, '
            'canClaim=$canClaim, claimed=$claimed');

        days.add(
          StepTransactions(
            date: start,
            steps: healthSteps,
            unclaimedSteps: unclaimedSteps,
            canClaim: canClaim,
            claimed: claimed,
            points: points,
            carbonPoints: carbonPoints,
          ),
        );
      }

      missedDays.value = days;
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch steps for a specific date from health app
  Future<Result<int>> _fetchStepsForDate(DateTime start, DateTime end) async {
    try {
      final result = await _healthRepository.fetchTotalSteps(
        startDate: start,
        endDate: end,
      );
      return result;
    } catch (e) {
      logger.e(
        'Error fetching steps for date ${DateFormat('yyyy-MM-dd').format(start)}',
        error: e,
      );
      return Result.error(Exception('Failed to fetch steps: $e'));
    }
  }

  /// Fetch claimed steps for a specific date from wallet transactions
  Future<Result<int>> _fetchClaimedStepsForDate({
    required String healthTrackerId,
    required DateTime start,
    required DateTime end,
  }) async {
    return _healthRepository.fetchClaimedStepsForDate(
      healthTrackerId: healthTrackerId,
      start: start,
      end: end,
    );
  }

  Future<Result<void>> claimDay(StepTransactions day) async {
    final user = _userRepository.user;
    if (user?.healthTracker == null) {
      logger.e('No health tracker ID available for claiming');
      return Result.error(Exception('No health tracker ID available'));
    }

    if (day.unclaimedSteps <= 0) {
      logger.w(
        'No unclaimed steps available for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
      );
      return Result.error(Exception('No unclaimed steps available'));
    }

    final start = day.date;
    final end = start
        .add(const Duration(days: 1))
        .subtract(const Duration(milliseconds: 1));

    // Only claim for unclaimed steps
    final result = await _healthRepository.claimPoints(
      healthTrackerId: user!.healthTracker,
      steps: day.unclaimedSteps, // Use unclaimed steps instead of total steps
      speed: 1,
      sourceId: 'claimed',
      startedDate: start,
      endedDate: end,
    );

    switch (result) {
      case Ok<int>():
        day.claimed = true;
        day.unclaimedSteps = 0; // Reset unclaimed steps after claiming
        day.canClaim = false; // Disable claim button
        logger.d(
          'Successfully claimed ${result.value} points for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
        );
        update();
        return const Result.ok(null);
      case Error<int>():
        if (result.error.toString().contains('Duplicated step transaction')) {
          _getStorageService.markTransactionAsClaimed(start, end, true);
          return Result.error(
            Exception('Points for ${DateFormat('yyyy-MM-dd').format(day.date)} have already been claimed.'),
          );
        }
        logger.e(
          'Failed to claim points for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
          error: result.error,
        );
        return Result.error(result.error);
    }
  }
}

class StepTransactions {
  StepTransactions({
    required this.date,
    required this.steps,
    required this.unclaimedSteps,
    required this.canClaim,
    required this.claimed,
    required this.points,
    required this.carbonPoints,
  });

  final DateTime date;
  int steps;
  int unclaimedSteps;
  bool canClaim;
  bool claimed;
  final int points;
  final double carbonPoints;
}
