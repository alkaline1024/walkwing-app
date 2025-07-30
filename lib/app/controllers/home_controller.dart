import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/utils/coin_calculator.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class HomeController extends GetxController {
  HomeController({
    required UserRepository userRepository,
    required WalletRepository walletRepository,
    required HealthRepository healthRepository,
  })  : _userRepository = userRepository,
        _walletRepository = walletRepository,
        _healthRepository = healthRepository;

  final UserRepository _userRepository;
  final WalletRepository _walletRepository;
  final HealthRepository _healthRepository;

  final username = ''.obs;

  // Stat card computed values
  final RxInt wwCoins = 0.obs;
  final RxInt calories = 0.obs;
  final RxDouble carbonReduction = 0.0.obs; // in grams
  final RxDouble carbonCoins = 0.0.obs;
  final RxInt claimedCoinsToday = 0.obs;
  final RxInt claimableCoinsToday = 0.obs;
  final RxInt unclaimedSteps = 0.obs;
  final RxInt totalSteps = 0.obs;

  /// Claim today's coins and return the number of coins claimed
  Future<Result<int>> claimTodayCoins() async {
    final user = _userRepository.user;
    if (user?.healthTracker == null) {
      return Result.error(Exception('No health tracker ID'));
    }

    // Calculate unclaimed steps
    final unclaimedStepsResult =
        await _healthRepository.calculateUnclaimedSteps(
      healthTrackerId: user!.healthTracker,
    );

    switch (unclaimedStepsResult) {
      case Ok<int>():
        final unclaimedSteps = unclaimedStepsResult.value;
        if (unclaimedSteps <= 0) {
          return Result.error(Exception('No new steps to claim'));
        }

        final now = DateTime.now();
        final midnight = DateTime(now.year, now.month, now.day);

        // Only claim coins for unclaimed steps
        final result = await _healthRepository.claimTodayCoins(
          healthTrackerId: user.healthTracker,
          steps: unclaimedSteps,
          speed: 1,
          sourceId: 'claimed',
          startedDate: midnight,
          endedDate: now,
        );

        // Refresh data after claiming
        if (result is Ok<int>) {
          await _fetchWalletBalance();
          await _fetchClaimedCoinsToday();
          await _fetchUnclaimedSteps();
        }
        return result;
      case Error<int>():
        return Result.error(unclaimedStepsResult.error);
    }
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchAll();
  }

  Future<void> fetchAll() async {
    await _fetchTotalSteps();
    await _fetchUser();
    await _fetchWalletBalance();
    await _fetchClaimedCoinsToday();
    await _fetchUnclaimedSteps();
  }

  Future<void> _fetchTotalSteps() async {
    final result = await _healthRepository.fetchTotalSteps();
    switch (result) {
      case Ok<int>():
        totalSteps.value = result.value;
      case Error<int>():
        logger.e('Failed to fetch total steps', error: result.error);
        totalSteps.value = 0;
    }
  }

  Future<void> _fetchUser() async {
    final result = await _userRepository.fetchUser();
    if (result is Ok) {
      username.value = _userRepository.user!.username.toString();
    }
  }

  Future<void> _fetchClaimedCoinsToday() async {
    final user = _userRepository.user;
    if (user?.wallet == null) {
      claimedCoinsToday.value = 0;
      return;
    }

    final result = await _walletRepository.fetchClaimedCoinsToday(
      walletId: user!.wallet,
    );

    switch (result) {
      case Ok<int>():
        claimedCoinsToday.value = result.value;
      case Error<int>():
        logger.e('Failed to fetch claimed coins today', error: result.error);
        claimedCoinsToday.value = 0;
    }
  }

  Future<void> _fetchWalletBalance() async {
    final result = await _walletRepository.fetchWalletBalance();
    switch (result) {
      case Ok():
        final wallet = result.value;
        // Directly update controller's reactive properties
        wwCoins.value = wallet.coins;
        carbonCoins.value = wallet.carbonCoins;
      case Error():
        logger.e('Failed to fetch wallet balance', error: result.error);
    }
  }

  /// Fetch unclaimed steps count and update claimable coins
  Future<void> _fetchUnclaimedSteps() async {
    final user = _userRepository.user;
    if (user?.healthTracker == null) {
      unclaimedSteps.value = 0;
      claimableCoinsToday.value = 0;
      return;
    }

    final result = await _healthRepository.calculateUnclaimedSteps(
      healthTrackerId: user!.healthTracker,
    );

    switch (result) {
      case Ok<int>():
        unclaimedSteps.value = result.value;
        claimableCoinsToday.value =
            CoinCalculator.calculateWWCoins(unclaimedSteps.value);
      case Error<int>():
        logger.e('Failed to fetch unclaimed steps', error: result.error);
        unclaimedSteps.value = 0;
        claimableCoinsToday.value = 0;
    }
  }
}
