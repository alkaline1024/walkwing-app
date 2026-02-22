import 'package:get/get.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/data/repositories/activity_repository.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart'
    show HealthPermissionState, HealthRepository;
import 'package:walkwing/app/data/repositories/highlight_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/walkwing_calculator.dart';

class HomeController extends GetxController {
  HomeController({
    required UserRepository userRepository,
    required WalletRepository walletRepository,
    required HealthRepository healthRepository,
    required BannerRepository bannerRepository,
    required HighlightRepository highlightRepository,
    required ActivityRepository activityRepository,
    required MissedPointsController missedPointsController,
  })  : _userRepository = userRepository,
        _walletRepository = walletRepository,
        _healthRepository = healthRepository,
        _bannerRepository = bannerRepository,
        _highlightRepository = highlightRepository,
        _activityRepository = activityRepository,
        _missedPointsController = missedPointsController;

  final UserRepository _userRepository;
  final WalletRepository _walletRepository;
  final HealthRepository _healthRepository;
  final BannerRepository _bannerRepository;
  final HighlightRepository _highlightRepository;
  final ActivityRepository _activityRepository;
  final MissedPointsController _missedPointsController;

  final healthPermissionState = HealthPermissionState.idle.obs;

  final username = ''.obs;
  final RxnString currentUserId = RxnString();

  // Stat card computed values
  final RxInt wwPoints = 0.obs;
  final RxDouble calories = 0.0.obs;
  final RxDouble carbonReduction = 0.0.obs; // in grams
  final RxDouble carbonPoints = 0.0.obs;
  final RxInt claimedPointsToday = 0.obs;
  final RxInt claimablePointsToday = 0.obs;
  final RxInt unclaimedSteps = 0.obs;
  final RxInt totalSteps = 0.obs;

  // Banner state
  final RxList<Banner> banners = <Banner>[].obs;
  final RxBool bannersLoading = false.obs;

  // Highlight state
  final RxList<HighlightPublicView> campaignHighlights =
      <HighlightPublicView>[].obs;
  final RxList<HighlightPublicView> challengeHighlights =
      <HighlightPublicView>[].obs;
  final RxBool highlightsLoading = false.obs;

  // Activity notification count
  final RxInt activityNotificationCount = 0.obs;

  // Getters
  MissedPointsController get missedPointsController => _missedPointsController;

  /// Claim today's points and return the number of points claimed
  Future<Result<int>> claimTodayPoints() async {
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

        // Only claim points for unclaimed steps
        final result = await _healthRepository.claimPoints(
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
          await _fetchClaimedPointsToday();
          await _fetchUnclaimedSteps();
          await _fetchTotalSteps();
          await _fetchCalories();
          await _fetchCarbonReduction();
        }
        return result;
      case Error<int>():
        return Result.error(unclaimedStepsResult.error);
    }
  }

  Future<void> requestHealthPermission(HealthPermissionState state) async {
    try {
      final granted = await _healthRepository.requestHealthPermission(state);
      logger.d('Health permissions granted: $granted');
    } catch (e) {
      logger.e('Error requesting health permissions: $e');
    }
  }

  Future<void> checkHealthPermission() async {
    try {
      final newState = await _healthRepository.fetchHealthPermission();
      healthPermissionState.value = newState;
      logger.d('Health permissions granted: $newState');
    } catch (e) {
      logger.e('Error checking/requesting health permissions: $e');
    }
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchAll();
  }

  Future<void> fetchAll() async {
    await checkHealthPermission();
    await Future.wait([
      _fetchTotalSteps(),
      _fetchUser(),
    ]);
    await Future.wait([
      _fetchCalories(),
      _fetchCarbonReduction(),
      _fetchWalletBalance(),
      _fetchClaimedPointsToday(),
      _fetchUnclaimedSteps(),
      _fetchBanners(),
      _fetchHighlights(),
      _fetchMissedDays(),
      _fetchActivityNotificationCount()
    ]);
  }

  Future<void> _fetchMissedDays() async {
    try {
      await _missedPointsController.fetchMissedDays();
    } catch (e) {
      logger.e('Error fetching missed days', error: e);
    }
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

  Future<void> _fetchCalories() async {
    calories.value = WalkwingCalculator.calculateCalories(totalSteps.value);
  }

  Future<void> _fetchCarbonReduction() async {
    carbonReduction.value =
        WalkwingCalculator.calculateCO2Reduction(totalSteps.value);
  }

  Future<void> _fetchUser() async {
    final result = await _userRepository.fetchUser();
    if (result is Ok) {
      final user = _userRepository.user!;
      username.value = user.username.toString();
      currentUserId.value = user.id;
    }
  }

  Future<void> _fetchClaimedPointsToday() async {
    final user = _userRepository.user;
    if (user?.wallet == null) {
      claimedPointsToday.value = 0;
      return;
    }

    final result = await _walletRepository.fetchClaimedPointsToday(
      walletId: user!.wallet,
    );

    switch (result) {
      case Ok<int>():
        claimedPointsToday.value = result.value;
      case Error<int>():
        logger.e('Failed to fetch claimed points today', error: result.error);
        claimedPointsToday.value = 0;
    }
  }

  Future<void> _fetchWalletBalance() async {
    final result = await _walletRepository.fetchWalletBalance();
    switch (result) {
      case Ok():
        final wallet = result.value;
        // Directly update controller's reactive properties
        wwPoints.value = wallet.point;
        carbonPoints.value = wallet.carbonPoint;
      case Error():
        logger.e('Failed to fetch wallet balance', error: result.error);
    }
  }

  /// Fetch unclaimed steps count and update claimable points
  Future<void> _fetchUnclaimedSteps() async {
    final user = _userRepository.user;
    if (user?.healthTracker == null) {
      unclaimedSteps.value = 0;
      claimablePointsToday.value = 0;
      return;
    }

    final result = await _healthRepository.calculateUnclaimedSteps(
      healthTrackerId: user!.healthTracker,
    );

    switch (result) {
      case Ok<int>():
        unclaimedSteps.value = result.value;
        claimablePointsToday.value =
            WalkwingCalculator.calculateWWPoints(unclaimedSteps.value);
      case Error<int>():
        logger.e('Failed to fetch unclaimed steps', error: result.error);
        unclaimedSteps.value = 0;
        claimablePointsToday.value = 0;
    }
  }

  Future<void> _fetchBanners() async {
    bannersLoading.value = true;
    final result = await _bannerRepository.getBanners();
    switch (result) {
      case Ok<List<Banner>>():
        banners.value = result.value;
      case Error<List<Banner>>():
        logger.e('Failed to fetch banners', error: result.error);
        banners.clear();
    }
    bannersLoading.value = false;
  }

  Future<void> _fetchHighlights() async {
    highlightsLoading.value = true;

    // Fetch campaign and challenge highlights in parallel
    final results = await Future.wait([
      _highlightRepository.getCampaignHighlights(),
      _highlightRepository.getChallengeHighlights(),
    ]);

    final campaignResult = results[0];
    final challengeResult = results[1];

    // Handle campaign highlights
    switch (campaignResult) {
      case Ok<List<HighlightPublicView>>():
        campaignHighlights.value = campaignResult.value;
      case Error<List<HighlightPublicView>>():
        logger.e('Failed to fetch campaign highlights',
            error: campaignResult.error);
        campaignHighlights.clear();
    }

    // Handle challenge highlights
    switch (challengeResult) {
      case Ok<List<HighlightPublicView>>():
        challengeHighlights.value = challengeResult.value;
      case Error<List<HighlightPublicView>>():
        logger.e('Failed to fetch challenge highlights',
            error: challengeResult.error);
        challengeHighlights.clear();
    }

    logger.d(
      'Loaded ${campaignHighlights.length} campaign highlights, ${challengeHighlights.length} challenge highlights',
    );
    highlightsLoading.value = false;
  }

  Future<void> _fetchActivityNotificationCount() async {
    final result = await _activityRepository.fetchActivityNotificationCount();
    switch (result) {
      case Ok<int>():
        activityNotificationCount.value = result.value;
      case Error<int>():
        logger.e('Failed to fetch activity notification count',
            error: result.error);
        activityNotificationCount.value = 0;
    }
  }
}
