import 'package:get/get.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class WalletRepository {
  WalletRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  // Reactive properties for wallet state
  final RxInt wwPoints = 0.obs;
  final RxDouble carbonPoints = 0.0.obs;

  /// Fetch the current user's wallet balance
  Future<Result<Wallet>> fetchWalletBalance() async {
    try {
      logger.t('Fetching wallet balance...');
      final response = await _api.apiV1WalletsGet();

      if (response.isSuccessful && response.body != null) {
        final wallet = response.body!;
        logger.d(
          'Wallet balance fetched: ${wallet.point} WW, '
          '${wallet.carbonPoint} CC',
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
    bool? hasPoint,
    bool? hasCarbonPoint,
  }) async {
    try {
      logger.t('Fetching wallet transactions for wallet: $walletId');
      final response = await _api.apiV1WalletsWalletIdTransactionsGet(
        walletId: walletId,
        startedDate: startedDate,
        endedDate: endedDate,
        page: page,
        size: size,
        hasPoint: hasPoint,
        hasCarbonPoint: hasCarbonPoint,
      );

      if (response.isSuccessful && response.body != null) {
        logger.d('Fetched ${response.body!.items.length} transactions');
        return Result.ok(response.body!);
      } else {
        // Handle 404 errors gracefully - no data found
        if (response.statusCode == 404) {
          logger
              .t('No wallet transactions found (404) - returning empty result');
          // Return an empty CustomizedPageWalletTransaction
          final emptyResult = CustomizedPageWalletTransaction(
            items: [],
            total: 0,
            page: page - 1,
            size: size,
          );
          return Result.ok(emptyResult);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching wallet transactions', error: e);
      return Result.error(Exception('Failed to fetch wallet transactions: $e'));
    }
  }

  /// Fetch the number of points claimed today from wallet transactions
  Future<Result<int>> fetchClaimedPointsToday({
    required String walletId,
  }) async {
    logger.t('Fetching claimed points today for wallet: $walletId');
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
          sum += tx.point;
        }
        logger.d('Claimed points today: $sum');
        return Result.ok(sum);
      case Error<CustomizedPageWalletTransaction>():
        // If there's an error (including 404), return 0 points claimed today
        logger.t('No claimed points found today, returning 0');
        return const Result.ok(0);
    }
  }

  /// Get total points (WW points + carbon points)
  double get totalPoints => wwPoints.value + carbonPoints.value;

  /// Reset wallet state (useful for logout)
  void reset() {
    wwPoints.value = 0;
    carbonPoints.value = 0.0;
  }
}
