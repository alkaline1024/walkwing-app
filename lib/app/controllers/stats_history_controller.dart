import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/walkwing_calculator.dart';

class StatsHistoryController extends GetxController {
  StatsHistoryController({
    required HealthRepository healthRepository,
    required UserRepository userRepository,
  })  : _healthRepository = healthRepository,
        _userRepository = userRepository;

  final HealthRepository _healthRepository;
  final UserRepository _userRepository;

  // 0 = Reduce Carbon, 1 = Burn Calories
  final RxInt selectedStatType = 0.obs;

  // 0 = Week, 1 = Month
  final RxInt selectedPeriod = 0.obs;

  final RxList<DailyStat> chartStats = <DailyStat>[].obs;
  final RxList<DailyStat> stats = <DailyStat>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    ever(selectedStatType, (_) => loadStats());
    ever(selectedPeriod, (_) => loadStats());

    loadStats();
  }

  void switchStatType(int index) {
    selectedStatType.value = index;
  }

  void switchPeriod(int index) {
    selectedPeriod.value = index;
  }

  Future<void> loadStats() async {
    final user = _userRepository.user;
    if (user == null) return;

    isLoading.value = true;

    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      DateTime startDate;
      int daysCount;
      if (selectedPeriod.value == 0) {
        // Week (last 7 days including today)
        daysCount = 7;
        startDate = today.subtract(const Duration(days: 6));
      } else {
        // Month (last 30 days including today)
        daysCount = 30;
        startDate = today.subtract(const Duration(days: 29));
      }
      // End date is end of today
      final endDate = today.add(const Duration(days: 1));

      final result = await _healthRepository.fetchStepTransactions(
        healthTrackerId: user.healthTracker,
        start: startDate,
        end: endDate,
      );

      final Map<String, double> dailyAggregates = {};

      if (result is Ok<List<StepTransaction>>) {
        final transactions = result.value;

        for (final tx in transactions) {
          final dateKey = tx.startedDate.toIso8601String().split('T').first;

          if (selectedStatType.value == 0) {
            // Carbon (g) - Calculate from steps since API field missing in client
            final carbon = WalkwingCalculator.calculateCO2Reduction(tx.steps);
            dailyAggregates[dateKey] = (dailyAggregates[dateKey] ?? 0) + carbon;
          } else {
            // Calories (kcal) - Field exists in client
            dailyAggregates[dateKey] =
                (dailyAggregates[dateKey] ?? 0) + tx.caloriesBurned;
          }
        }
      }

      // 1. Populate List (stats) - Only days with data, descending
      final List<DailyStat> newListStats = [];
      final sortedKeys = dailyAggregates.keys.toList()
        ..sort((a, b) => b.compareTo(a));
      for (final key in sortedKeys) {
        newListStats.add(DailyStat(
          date: DateTime.parse(key),
          value: dailyAggregates[key]!,
          unit: selectedStatType.value == 0 ? 'g CO₂' : 'kcal',
        ));
      }
      stats.value = newListStats;

      // 2. Populate Chart (chartStats) - Full range, ascending
      final List<DailyStat> newChartStats = [];
      for (int i = 0; i < daysCount; i++) {
        final date = startDate.add(Duration(days: i));
        final key = date.toIso8601String().split('T').first;
        final value = dailyAggregates[key] ?? 0.0;
        
        newChartStats.add(DailyStat(
          date: date,
          value: value,
          unit: selectedStatType.value == 0 ? 'g CO₂' : 'kcal',
        ));
      }
      chartStats.value = newChartStats;

    } catch (e) {
      print('Error loading stats: $e');
    } finally {
      isLoading.value = false;
    }
  }

  double get totalValue => stats.fold(0, (sum, item) => sum + item.value);
  String get totalUnit => stats.isNotEmpty ? stats.first.unit : '';

  String get statTitle =>
      selectedStatType.value == 0 ? 'ลดคาร์บอนรวม' : 'เผาผลาญแคลอรี่รวม';
}

class DailyStat {
  final DateTime date;
  final double value;
  final String unit;

  DailyStat({
    required this.date,
    required this.value,
    required this.unit,
  });
}
