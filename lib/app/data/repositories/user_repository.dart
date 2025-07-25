import 'package:get/get.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UserRepository {
  UserRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;
  User? _user;

  final RxInt wwCoins = 0.obs;
  final RxDouble carbonCoins = 0.0.obs;

  User? get user => _user;

  static const int _stepsPerWWCoin = 100;

  Future<Result<void>> fetchUserInfo() async {
    final response = await _api.apiV1AuthMeGet();
    if (response.isSuccessful) {
      _user = response.body;
      return const Result.ok(null);
    } else {
      logger.d(AppException(response.error!));
      return Result.error(AppException(response.error!));
    }
  }

  /// Fetch the number of coins claimed today from wallet transactions
  Future<int> fetchClaimedCoinsToday() async {
    if (_user == null) {
      await fetchUserInfo();
    }
    final walletId = _user?.wallet;
    if (walletId == null) return 0;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final startedDate = today.toIso8601String().split('T').first;
    final endedDate = tomorrow.toIso8601String().split('T').first;
    final response = await _api.apiV1WalletsWalletIdTransactionsGet(
      walletId: walletId,
      startedDate: startedDate,
      endedDate: endedDate,
      page: 1,
      size: 100,
    );
    if (response.isSuccessful && response.body != null) {
      logger.t(response.body!.toJson());
      final items = response.body!.items;
      var sum = 0;
      for (final tx in items) {
        sum += tx.coins;
      }
      return sum;
    }
    return 0;
  }

  /// Fetch the user's wallet coins (balance) from the wallet API
  Future<double> fetchUserWalletCoins() async {
    if (_user == null) {
      await fetchUserInfo();
    }
    final userId = _user?.id;
    if (userId == null) return 0;
    try {
      final response = await _api.apiV1WalletsGet();
      if (response.isSuccessful) {
        wwCoins.value = response.body!.coins;
        carbonCoins.value = response.body!.carbonCoins;
        final totalCoins = wwCoins.value + carbonCoins.value;
        return totalCoins;
      } else {
        logger.e(AppException(response.error!));
        return 0;
      }
    } catch (e) {
      logger.e(e);
      return 0;
    }
  }

  /// Claim today's coins by creating a health transaction
  Future<Result<int>> claimTodayCoins({
    required int steps,
    required double speed,
    required String sourceId,
    required DateTime startedDate,
    required DateTime endedDate,
  }) async {
    if (_user == null) {
      await fetchUserInfo();
    }
    final healthTrackerId = _user?.healthTracker;
    if (healthTrackerId == null) {
      return Result.error(Exception('No health tracker ID'));
    }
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
      // Assume coins = steps ~/ 100 (same as HomeController logic)
      final coins = steps ~/ _stepsPerWWCoin;
      return Result.ok(coins);
    } else {
      logger.d(AppException(response.error!));
      return Result.error(AppException(response.error!));
    }
  }
}
