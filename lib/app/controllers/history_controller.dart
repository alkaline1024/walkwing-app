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
  ];

  final RxInt selectedCategoryIndex = 0.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(DateTime.now());

  final RxMap<String, List<HistoryItem>> _data =
      <String, List<HistoryItem>>{}.obs;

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

  List<HistoryItem> get currentItems =>
      _data[categories[selectedCategoryIndex.value]] ?? const <HistoryItem>[];

  Future<void> _fetchAll() async {
    // Ensure we have user info
    if (_userRepository.user == null) {
      await _userRepository.fetchUser();
    }

    final baseDate = selectedDate.value ?? DateTime.now();
    final endExclusive = DateTime(baseDate.year, baseDate.month, baseDate.day)
        .add(const Duration(days: 1));
    final startInclusive = endExclusive.subtract(const Duration(days: 7));

    await Future.wait([
      _fetchWalletHistory(startInclusive, endExclusive),
      _fetchStepHistory(startInclusive, endExclusive),
    ]);
  }

  Future<void> _fetchWalletHistory(
    DateTime startInclusive,
    DateTime endExclusive,
  ) async {
    final walletId = _userRepository.user?.wallet;
    if (walletId == null || walletId.isEmpty) {
      logger.e('No wallet ID available to fetch wallet transactions');
      _data['WW points'] = _buildEmptyDays(startInclusive, endExclusive);
      _data['Carbon points'] = _buildEmptyDays(startInclusive, endExclusive);
      _data.refresh();
      return;
    }

    final startedDate = DateFormat('yyyy-MM-dd').format(startInclusive);
    final endedDate = DateFormat('yyyy-MM-dd').format(endExclusive);

    final result = await _walletRepository.fetchWalletTransactions(
      walletId: walletId,
      startedDate: startedDate,
      endedDate: endedDate,
    );

    switch (result) {
      case Ok<CustomizedPageWalletTransaction>():
        final items = result.value.items;
        logger.d(items);
        final filtered = items.where(_isMintStepTransaction);
        final daily = <String, _WalletDaySum>{};
        for (final tx in filtered) {
          final key = DateFormat('yyyy-MM-dd').format(tx.createdDate);
          daily.update(
            key,
            (v) => v.copyWith(
              coins: v.coins + tx.coins,
              carbonCoins: v.carbonCoins + tx.carbonCoins,
            ),
            ifAbsent: () =>
                _WalletDaySum(coins: tx.coins, carbonCoins: tx.carbonCoins),
          );
        }

        _data['WW points'] = _mapDays(
          startInclusive,
          endExclusive,
          (dateKey) => (daily[dateKey]?.coins ?? 0).toDouble(),
        );
        _data['Carbon points'] = _mapDays(
          startInclusive,
          endExclusive,
          (dateKey) => daily[dateKey]?.carbonCoins ?? 0.0,
        );
        _data.refresh();
      case Error<CustomizedPageWalletTransaction>():
        logger.e('Failed to fetch wallet transactions', error: result.error);
        _data['WW points'] = _buildEmptyDays(startInclusive, endExclusive);
        _data['Carbon points'] = _buildEmptyDays(startInclusive, endExclusive);
        _data.refresh();
    }
  }

  // Only include transactions that mint coins from steps.
  // If the swagger model doesn't expose the type, fall back to positive amounts.
  bool _isMintStepTransaction(WalletTransaction tx) {
    try {
      final dynamic dyn = tx;
      final dynamic txnType = dyn.transactionType;
      if (txnType is String) {
        return txnType == 'mint_step_transaction_coins';
      }
      if (txnType != null &&
          txnType.toString() == 'mint_step_transaction_coins') {
        return true;
      }
    } catch (_) {
      // ignore and use fallback below
    }
    return tx.coins > 0 || tx.carbonCoins > 0;
  }

  Future<void> _fetchStepHistory(
    DateTime startInclusive,
    DateTime endExclusive,
  ) async {
    final healthTrackerId = _userRepository.user?.healthTracker;
    if (healthTrackerId == null || healthTrackerId.isEmpty) {
      logger.e('No health tracker ID available to fetch step transactions');
      _data['Carbon Reduction'] = _buildEmptyDays(startInclusive, endExclusive);
      _data['Calories Burning'] = _buildEmptyDays(startInclusive, endExclusive);
      _data.refresh();
      return;
    }

    final daily = <String, _StepDaySum>{};
    // Iterate day-by-day within the 7-day window
    for (var i = 0; i < 7; i++) {
      final dayEnd = endExclusive.subtract(Duration(days: i));
      final dayStart = dayEnd;
      final dateKey = DateFormat('yyyy-MM-dd').format(dayStart);

      // get sum of steps in range
      final res = await _healthRepository.fetchClaimedStepsForDate(
        healthTrackerId: healthTrackerId,
        start: dayStart,
        end: dayEnd,
      );

      switch (res) {
        case Ok<int>():
          final steps = res.value;
          final calories = WalkwingCalculator.calculateCalories(steps);
          final co2 = WalkwingCalculator.calculateCO2Reduction(steps);
          daily[dateKey] = _StepDaySum(calories: calories, co2: co2);
        case Error<int>():
          logger.e(
            'Failed to fetch claimed steps for $dateKey',
            error: res.error,
          );
          daily[dateKey] = const _StepDaySum(calories: 0, co2: 0);
      }
    }

    _data['Calories Burning'] = _mapDays(
      startInclusive,
      endExclusive,
      (dateKey) => daily[dateKey]?.calories ?? 0,
    );
    _data['Carbon Reduction'] = _mapDays(
      startInclusive,
      endExclusive,
      (dateKey) => daily[dateKey]?.co2 ?? 0,
    );
    _data.refresh();
  }

  List<HistoryItem> _buildEmptyDays(
    DateTime startInclusive,
    DateTime endExclusive,
  ) {
    final items = <HistoryItem>[];
    for (var i = 0; i < 7; i++) {
      final date = endExclusive.subtract(Duration(days: i + 1));
      items.add(HistoryItem(date: date, point: 0));
    }
    return items;
  }

  List<HistoryItem> _mapDays(
    DateTime startInclusive,
    DateTime endExclusive,
    double Function(String dateKey) valueFor,
  ) {
    final items = <HistoryItem>[];
    // Build in reverse chronological order: today, yesterday, ...
    for (var i = 0; i < 7; i++) {
      final date = endExclusive.subtract(Duration(days: i + 1));
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      items.add(HistoryItem(date: date, point: valueFor(dateKey)));
    }
    return items;
  }
}

class _WalletDaySum {
  const _WalletDaySum({required this.coins, required this.carbonCoins});
  final int coins;
  final double carbonCoins;

  _WalletDaySum copyWith({int? coins, double? carbonCoins}) => _WalletDaySum(
        coins: coins ?? this.coins,
        carbonCoins: carbonCoins ?? this.carbonCoins,
      );
}

class _StepDaySum {
  const _StepDaySum({required this.calories, required this.co2});
  final double calories;
  final double co2; // grams

  _StepDaySum copyWith({double? calories, double? co2}) => _StepDaySum(
        calories: calories ?? this.calories,
        co2: co2 ?? this.co2,
      );
}
