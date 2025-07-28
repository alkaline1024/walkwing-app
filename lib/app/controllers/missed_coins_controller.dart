import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/coin_calculator.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/pagination_utils.dart';
import 'package:walkwing/app/utils/result.dart';

class MissedCoinsController extends GetxController {
  MissedCoinsController({
    required this.userRepository,
    required this.walletRepository,
    required this.api,
    required this.healthController,
  });

  final UserRepository userRepository;
  final WalletRepository walletRepository;
  final Walkwingapi api;
  final HealthController healthController;

  final RxList<StepTransactions> missedDays = <StepTransactions>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> fetchMissedDays() async {
    isLoading.value = true;
    final now = DateTime.now();
    final days = <StepTransactions>[];
    final healthTrackerId = userRepository.user?.healthTracker ?? '';

    for (var i = 1; i <= 3; i++) {
      final day = now.subtract(Duration(days: i));
      final start = DateTime(day.year, day.month, day.day);
      final end = start
          .add(const Duration(days: 1))
          .subtract(const Duration(milliseconds: 1));

      final healthStepsResult = await _fetchStepsForDate(start, end);
      final healthSteps = switch (healthStepsResult) {
        Ok<int>() => healthStepsResult.value,
        Error<int>() => 0,
      };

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
      final coins = CoinCalculator.calculateWWCoins(unclaimedSteps);
      final canClaim = coins > 0;
      final claimed = coins <= 0;

      logger.d('Day ${DateFormat('yyyy-MM-dd').format(start)}: '
          'health=$healthSteps, claimedSteps=$claimedSteps, '
          'unclaimed=$unclaimedSteps, canClaim=$canClaim, claimed=$claimed');

      days.add(
        StepTransactions(
          date: start,
          steps: healthSteps,
          unclaimedSteps: unclaimedSteps,
          canClaim: canClaim,
          claimed: claimed,
          coins: coins,
        ),
      );
    }

    missedDays.value = days;
    isLoading.value = false;
  }

  /// Fetch steps for a specific date from health app
  Future<Result<int>> _fetchStepsForDate(DateTime start, DateTime end) async {
    try {
      // Use getTotalStepsByDateTime directly to get Result
      final result = await healthController.getTotalStepsByDateTime(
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
    final allTransactionsResult =
        await PaginationUtils.fetchAllPages<StepTransaction>(
      fetchPage: (page, size) => api.apiV1HealthsHealthTrackerIdTransactionsGet(
        healthTrackerId: healthTrackerId,
        startedDate: DateFormat('yyyy-MM-dd').format(start),
        endedDate: DateFormat('yyyy-MM-dd').format(end),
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
        return Result.ok(totalClaimedSteps);
      case Error<List<StepTransaction>>():
        return Result.error(allTransactionsResult.error);
    }
  }

  Future<void> claimDay(StepTransactions day) async {
    final user = userRepository.user;
    if (user?.healthTracker == null) {
      logger.e('No health tracker ID available for claiming');
      return;
    }

    if (day.unclaimedSteps <= 0) {
      logger.w(
        'No unclaimed steps available for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
      );
      return;
    }

    final start = day.date;
    final end = start
        .add(const Duration(days: 1))
        .subtract(const Duration(milliseconds: 1));

    // Only claim for unclaimed steps
    final result = await walletRepository.claimTodayCoins(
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
          'Successfully claimed ${result.value} coins for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
        );
        update();
      case Error<int>():
        logger.e(
          'Failed to claim coins for day ${DateFormat('yyyy-MM-dd').format(day.date)}',
          error: result.error,
        );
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
    required this.coins,
  });

  final DateTime date;
  final int steps;
  int unclaimedSteps;
  bool canClaim;
  bool claimed;
  final int coins;
}
