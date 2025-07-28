import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/pagination_utils.dart';
import 'package:walkwing/app/utils/result.dart';

class MissedCoinsController extends GetxController {
  MissedCoinsController({
    required this.userRepository,
    required this.walletRepository,
    required this.api,
  });

  final UserRepository userRepository;
  final WalletRepository walletRepository;
  final Walkwingapi api;

  final RxList<StepTransactions> missedDays = <StepTransactions>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMissedDays();
  }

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

      // Use pagination utility to fetch all step transactions for the day
      final allTransactionsResult =
          await PaginationUtils.fetchAllPages<StepTransaction>(
        fetchPage: (page, size) =>
            api.apiV1HealthsHealthTrackerIdTransactionsGet(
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

      var totalSteps = 0;
      var claimedSteps = 0;
      var claimed = false;
      var coins = 0;

      switch (allTransactionsResult) {
        case Ok<List<StepTransaction>>():
          final transactions = allTransactionsResult.value;
          for (final tx in transactions) {
            totalSteps += tx.steps;
            if (tx.sourceId == 'claimed') {
              claimedSteps += tx.steps;
              claimed = true;
            }
          }
          coins = totalSteps ~/ 100; // Calculate coins based on total steps
        case Error<List<StepTransaction>>():
          logger.e(
            'Failed to fetch transactions for day ${DateFormat('yyyy-MM-dd').format(start)}',
            error: allTransactionsResult.error,
          );
        // Continue with default values
      }

      days.add(
        StepTransactions(
          date: start,
          steps: totalSteps,
          unclaimedSteps: totalSteps - claimedSteps,
          canClaim: (totalSteps - claimedSteps) >= 10000, // Example threshold
          claimed: claimed,
          coins: coins,
        ),
      );
    }

    missedDays.value = days;
    isLoading.value = false;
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
  int unclaimedSteps; // Make this mutable so we can update it after claiming
  final bool canClaim;
  bool claimed;
  final int coins;
}
