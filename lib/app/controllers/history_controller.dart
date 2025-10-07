import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/walkwing_calculator.dart';

class HistoryItem {
  const HistoryItem({required this.date, required this.point});
  final DateTime date;
  final double point;
}

class DailyData {
  const DailyData({
    this.steps = 0,
    this.calories = 0.0,
    this.co2 = 0.0,
    this.coins = 0,
    this.carbonCoins = 0.0,
  });

  final int steps;
  final double calories;
  final double co2;
  final int coins;
  final double carbonCoins;

  DailyData copyWith({
    int? steps,
    double? calories,
    double? co2,
    int? coins,
    double? carbonCoins,
  }) =>
      DailyData(
        steps: steps ?? this.steps,
        calories: calories ?? this.calories,
        co2: co2 ?? this.co2,
        coins: coins ?? this.coins,
        carbonCoins: carbonCoins ?? this.carbonCoins,
      );
}

class HistoryController extends GetxController {
  HistoryController()
      : _userRepository = Get.find<UserRepository>(),
        _walletRepository = Get.find<WalletRepository>(),
        _healthRepository = Get.find<HealthRepository>();

  final UserRepository _userRepository;
  final WalletRepository _walletRepository;
  final HealthRepository _healthRepository;

  final List<String> categories = const [
    'Carbon points',
    'WW points',
    'Carbon Reduction',
    'Calories Burning',
    'Steps',
  ];

  final RxInt selectedCategoryIndex = 0.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(DateTime.now());

  final RxMap<String, DailyData> _dailyData = <String, DailyData>{}.obs;

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;
    if (arg is int && arg >= 0 && arg < categories.length) {
      selectedCategoryIndex.value = arg;
    }
    ever<DateTime?>(selectedDate, (_) => _fetchAll());
    _fetchAll();
  }

  set selectedCategory(int index) => selectedCategoryIndex.value = index;

  set selectDate(DateTime? date) => selectedDate.value = date;

  List<HistoryItem> get currentItems {
    final category = categories[selectedCategoryIndex.value];
    final items = <HistoryItem>[];

    _dailyData.forEach((dateKey, data) {
      final date = DateTime.parse(dateKey);
      double value;

      switch (category) {
        case 'Carbon points':
          value = data.carbonCoins;
        case 'WW points':
          value = data.coins.toDouble();
        case 'Carbon Reduction':
          value = data.co2;
        case 'Calories Burning':
          value = data.calories;
        case 'Steps':
          value = data.steps.toDouble();
        default:
          value = 0.0;
      }

      if (value > 0) {
        items.add(HistoryItem(date: date, point: value));
      }
    });

    // Sort by date descending (newest first)
    items.sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  Future<void> _fetchAll() async {
    // Ensure we have user info
    if (_userRepository.user == null) {
      await _userRepository.fetchUser();
    }

    final baseDate = selectedDate.value ?? DateTime.now();
    final endExclusive = DateTime(baseDate.year, baseDate.month, baseDate.day)
        .add(const Duration(days: 1));

    // Initialize daily data for the 7-day period
    _dailyData.clear();
    for (var i = 0; i < 7; i++) {
      final date = endExclusive.subtract(Duration(days: i + 1));
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      _dailyData[dateKey] = const DailyData();
    }

    await Future.wait([
      _fetchWalletData(endExclusive),
      _fetchStepData(endExclusive),
    ]);

    _dailyData.refresh();
  }

  Future<void> _fetchWalletData(DateTime endExclusive) async {
    final walletId = _userRepository.user?.wallet;
    if (walletId == null || walletId.isEmpty) {
      logger.e('No wallet ID available to fetch wallet transactions');
      return;
    }

    final startInclusive = endExclusive.subtract(const Duration(days: 7));
    final startedDate = DateFormat('yyyy-MM-dd').format(startInclusive);
    final endedDate = DateFormat('yyyy-MM-dd').format(endExclusive);

    final result = await _walletRepository.fetchWalletTransactions(
      walletId: walletId,
      startedDate: startedDate,
      endedDate: endedDate,
    );

    switch (result) {
      case Ok<CustomizedPageWalletTransaction>():
        final transactions = result.value.items.where(_isMintStepTransaction);

        for (final tx in transactions) {
          final dateKey =
              DateFormat('yyyy-MM-dd').format(tx.createdDate.toLocal());
          if (_dailyData.containsKey(dateKey)) {
            _dailyData[dateKey] = _dailyData[dateKey]!.copyWith(
              coins: _dailyData[dateKey]!.coins + tx.point,
              carbonCoins: _dailyData[dateKey]!.carbonCoins + tx.carbonPoint,
            );
          }
        }
      case Error<CustomizedPageWalletTransaction>():
        logger.e('Failed to fetch wallet transactions', error: result.error);
    }
  }

  // Only include transactions that mint coins from steps.
  bool _isMintStepTransaction(WalletTransaction tx) {
    final isMintbyStep = tx.transactionType ==
        WalletTransactionTransactionType.mintStepTransactionPoint;
    if (isMintbyStep) {
      return true;
    }
    return false;
  }

  Future<void> _fetchStepData(DateTime endExclusive) async {
    final healthTrackerId = _userRepository.user?.healthTracker;
    if (healthTrackerId == null || healthTrackerId.isEmpty) {
      logger.e('No health tracker ID available to fetch step transactions');
      return;
    }

    // Fetch step data for each day in the 7-day window
    for (var i = 0; i < 7; i++) {
      final dayEnd = endExclusive.subtract(Duration(days: i));
      final dayStart = dayEnd;
      final dateKey = DateFormat('yyyy-MM-dd').format(dayStart);

      if (!_dailyData.containsKey(dateKey)) continue;

      final result = await _healthRepository.fetchClaimedStepsForDate(
        healthTrackerId: healthTrackerId,
        start: dayStart,
        end: dayEnd,
      );

      switch (result) {
        case Ok<int>():
          final steps = result.value;
          final calories = WalkwingCalculator.calculateCalories(steps);
          final co2 = WalkwingCalculator.calculateCO2Reduction(steps);

          _dailyData[dateKey] = _dailyData[dateKey]!.copyWith(
            steps: steps,
            calories: calories,
            co2: co2,
          );
        case Error<int>():
          logger.e(
            'Failed to fetch claimed steps for $dateKey',
            error: result.error,
          );
      }
    }
  }
}
