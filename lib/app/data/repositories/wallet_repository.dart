import 'package:get/get.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/coin_calculator.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/pagination_utils.dart';
import 'package:walkwing/app/utils/result.dart';

class WalletRepository {
  WalletRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  // Reactive properties for wallet state
  final RxInt wwCoins = 0.obs;
  final RxDouble carbonCoins = 0.0.obs;

  int _calculateCoinsFromSteps(int steps) {
    return CoinCalculator.calculateWWCoins(steps);
  }

  /// Fetch the current user's wallet balance
  Future<Result<Wallet>> fetchWalletBalance() async {
    try {
      logger.t('Fetching wallet balance...');
      final response = await _api.apiV1WalletsGet();

      if (response.isSuccessful && response.body != null) {
        final wallet = response.body!;
        logger.d(
          'Wallet balance fetched: ${wallet.coins} WW, '
          '${wallet.carbonCoins} CC',
        );
        return Result.ok(wallet);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching wallet balance', error: e);
      return Result.error(Exception('Failed to fetch wallet balance: $e'));
    }
  }

  /// Fetch wallet transactions for a specific date range
  Future<Result<CustomizedPageWalletTransaction>> fetchWalletTransactions({
    required String walletId,
    String? startedDate,
    String? endedDate,
    int page = 1,
    int size = 100,
  }) async {
    try {
      logger.t('Fetching wallet transactions for wallet: $walletId');
      final response = await _api.apiV1WalletsWalletIdTransactionsGet(
        walletId: walletId,
        startedDate: startedDate,
        endedDate: endedDate,
        page: page,
        size: size,
      );

      if (response.isSuccessful && response.body != null) {
        logger.d('Fetched ${response.body!.items.length} transactions');
        return Result.ok(response.body!);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching wallet transactions', error: e);
      return Result.error(Exception('Failed to fetch wallet transactions: $e'));
    }
  }

  /// Fetch the number of coins claimed today from wallet transactions
  Future<Result<int>> fetchClaimedCoinsToday({
    required String walletId,
  }) async {
    logger.t('Fetching claimed coins today for wallet: $walletId');
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final startedDate = today.toIso8601String().split('T').first;
    final endedDate = tomorrow.toIso8601String().split('T').first;

    final result = await fetchWalletTransactions(
      walletId: walletId,
      startedDate: startedDate,
      endedDate: endedDate,
    );

    switch (result) {
      case Ok<CustomizedPageWalletTransaction>():
        final items = result.value.items;
        var sum = 0;
        for (final tx in items) {
          sum += tx.coins;
        }
        logger.d('Claimed coins today: $sum');
        return Result.ok(sum);
      case Error<CustomizedPageWalletTransaction>():
        return Result.error(result.error);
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

    final allTransactionsResult =
        await PaginationUtils.fetchAllPages<StepTransaction>(
      fetchPage: (page, size) =>
          _api.apiV1HealthsHealthTrackerIdTransactionsGet(
        healthTrackerId: healthTrackerId,
        // startDate is time of 0:00 of that day, enddata is time when claimed
        startedDate: today.toIso8601String().split('T').first,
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
        final allTransactions = allTransactionsResult.value;
        var totalClaimedSteps = 0;
        for (final transaction in allTransactions) {
          totalClaimedSteps += transaction.steps;
        }

        logger.d('Total claimed steps today: $totalClaimedSteps');
        return Result.ok(totalClaimedSteps);
      case Error<List<StepTransaction>>():
        return Result.error(allTransactionsResult.error);
    }
  }

  /// Calculate unclaimed steps available for claiming today
  Future<Result<int>> calculateUnclaimedSteps({
    required String healthTrackerId,
    required int totalStepsFromHealth,
  }) async {
    logger
        .t('Calculating unclaimed steps for health tracker: $healthTrackerId');

    final claimedStepsResult = await fetchClaimedStepsToday(
      healthTrackerId: healthTrackerId,
    );

    switch (claimedStepsResult) {
      case Ok<int>():
        final claimedSteps = claimedStepsResult.value;
        final unclaimedSteps = totalStepsFromHealth - claimedSteps;
        final result = unclaimedSteps < 0 ? 0 : unclaimedSteps;

        logger.d(
          'Unclaimed steps: $result (total: $totalStepsFromHealth, claimed: $claimedSteps)',
        );
        return Result.ok(result);
      case Error<int>():
        return Result.error(claimedStepsResult.error);
    }
  }

  /// Claim today's coins by creating a health transaction
  Future<Result<int>> claimTodayCoins({
    required String healthTrackerId,
    required int steps,
    required double speed,
    required String sourceId,
    required DateTime startedDate,
    required DateTime endedDate,
  }) async {
    try {
      logger.t(
        'Claiming coins: $steps steps for health tracker: $healthTrackerId',
      );
      final body = CreateStepTransaction(
        steps: steps,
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
        // Calculate coins based on steps (same logic as HomeController)
        final coins = _calculateCoinsFromSteps(steps);
        logger.d(
          'Coins claimed successfully: $coins coins for $steps steps',
        );
        return Result.ok(coins);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error claiming coins', error: e);
      return Result.error(Exception('Failed to claim coins: $e'));
    }
  }

  /// Get total coins (WW coins + carbon coins)
  double get totalCoins => wwCoins.value + carbonCoins.value;

  /// Reset wallet state (useful for logout)
  void reset() {
    wwCoins.value = 0;
    carbonCoins.value = 0.0;
  }
}
