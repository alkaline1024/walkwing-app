import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/utils/result.dart';

class HomeController extends GetxController {
  HomeController({
    required HealthController healthController,
    required UserRepository userRepository,
  })  : _healthController = healthController,
        _userRepository = userRepository;

  final HealthController _healthController;
  final UserRepository _userRepository;

  final username = ''.obs;

  // Stat card computed values
  final RxInt wwCoins = 0.obs;
  final RxInt calories = 0.obs;
  final RxDouble carbonReduction = 0.0.obs; // in grams
  final RxDouble carbonCoins = 0.0.obs;
  final RxInt claimedCoinsToday = 0.obs;

  static const int stepsPerWWCoin = 100;
  static const int stepsPer50Kcal = 1000;
  static const double kcalPer1000Steps = 50;
  static const double co2PerKm = 175; // grams
  static const double stepsPerKm = 1312; // average steps per km (approximate)
  static const double co2PerStep = co2PerKm / stepsPerKm;
  static const double gramsPerCarbonCoin = 100;

  int get claimableCoinsToday =>
      (wwCoins.value - claimedCoinsToday.value).clamp(0, wwCoins.value);

  @override
  Future<void> onInit() async {
    super.onInit();
    // Listen to totalSteps changes and update stats
    ever<int>(_healthController.totalSteps, (_) => _updateStats());
    await fetchAll();
  }

  void _updateStats() {
    final steps = _healthController.totalSteps.value;
    wwCoins.value = steps ~/ stepsPerWWCoin;
    calories.value = ((steps / stepsPer50Kcal) * kcalPer1000Steps).round();
    carbonReduction.value = steps * co2PerStep;
    carbonCoins.value = carbonReduction.value / gramsPerCarbonCoin;
  }

  Future<void> fetchAll() async {
    await _fetchTotalSteps();
    await _fetchUserInfo();
    await _fetchClaimedCoinsToday();
  }

  Future<void> _fetchTotalSteps() async {
    await _healthController.fetchTotalSteps();
  }

  Future<void> _fetchUserInfo() async {
    final result = await _userRepository.fetchUserInfo();
    if (result is Ok) {
      username.value = _userRepository.user!.username.toString();
    }
  }

  Future<void> _fetchClaimedCoinsToday() async {
    final coins = await _userRepository.fetchClaimedCoinsToday();
    claimedCoinsToday.value = coins;
  }
}
