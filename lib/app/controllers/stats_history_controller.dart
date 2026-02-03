import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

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

  // Pagination for stats list
  final RxInt currentPage = 1.obs;
  final RxInt totalPages = 1.obs;

  // Cached data from first API call for chart use
  final RxList<DailyStepTransaction> cachedDailyData = <DailyStepTransaction>[].obs;

  // Display data
  final RxList<DailyStat> chartStats = <DailyStat>[].obs;
  final RxList<DailyStat> stats = <DailyStat>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
  }

  void switchStatType(int index) {
    if (selectedStatType.value == index) return;
    selectedStatType.value = index;
    updateChartFromCache();
    _updateStatsListFromCache();
  }

  void switchPeriod(int index) {
    if (selectedPeriod.value == index) return;
    selectedPeriod.value = index;
    updateChartFromCache();
  }

  /// Load initial data from API (page 1) and cache for chart
  Future<void> loadInitialData() async {
    final user = _userRepository.user;
    if (user == null) return;

    isLoading.value = true;

    try {
      final result = await _healthRepository.fetchDailyStepTransactions(
        healthTrackerId: user.healthTracker,
        page: 1,
      );

      if (result is Ok<CustomizedPageDailyStepTransaction>) {
        final response = result.value;
        
        // Cache for chart use
        cachedDailyData.value = response.items;
        
        // Set pagination info
        totalPages.value = (response.pages as int?) ?? 1;
        currentPage.value = 1;
        
        // Update chart with cached data
        updateChartFromCache();
        
        // Update stats list
        _mapDailyAggregateToStats(response.items);
      }
    } catch (e) {
      print('Error loading initial data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Load specific page for stats list (does not affect chart)
  Future<void> loadPagedStats(int page) async {
    final user = _userRepository.user;
    if (user == null) return;
    if (page < 1 || page > totalPages.value) return;

    isLoading.value = true;

    try {
      final result = await _healthRepository.fetchDailyStepTransactions(
        healthTrackerId: user.healthTracker,
        page: page,
      );

      if (result is Ok<CustomizedPageDailyStepTransaction>) {
        final response = result.value;
        
        currentPage.value = page;
        totalPages.value = (response.pages as int?) ?? 1;
        
        // Update stats list only
        _mapDailyAggregateToStats(response.items);
      }
    } catch (e) {
      print('Error loading paged stats: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Update chart from cached data with date filling
  void updateChartFromCache() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    final int daysCount = selectedPeriod.value == 0 ? 7 : 30;
    final startDate = today.subtract(Duration(days: daysCount - 1));
    
    // Create a map for quick lookup by date string
    final Map<String, DailyStepTransaction> dataMap = {};
    for (final item in cachedDailyData) {
      final dateKey = _dateToKey(item.date);
      dataMap[dateKey] = item;
    }
    
    // Fill all dates in range
    final List<DailyStat> newChartStats = [];
    for (int i = 0; i < daysCount; i++) {
      final date = startDate.add(Duration(days: i));
      final dateKey = _dateToKey(date);
      
      final aggregate = dataMap[dateKey];
      final value = aggregate != null
          ? (selectedStatType.value == 0
              ? aggregate.carbonFootprint
              : aggregate.caloriesBurned)
          : 0.0;
      
      newChartStats.add(DailyStat(
        date: date,
        value: value,
        unit: selectedStatType.value == 0 ? 'g CO₂' : 'kcal',
      ));
    }
    
    chartStats.value = newChartStats;
  }

  /// Update stats list from cached data (used when switching stat type)
  void _updateStatsListFromCache() {
    _mapDailyAggregateToStats(cachedDailyData);
  }

  /// Map DailyStepTransaction list to DailyStat list for display
  void _mapDailyAggregateToStats(List<DailyStepTransaction> aggregates) {
    final List<DailyStat> newStats = [];
    for (final item in aggregates) {
      final value = selectedStatType.value == 0
          ? item.carbonFootprint
          : item.caloriesBurned;
      
      newStats.add(DailyStat(
        date: item.date,
        value: value,
        unit: selectedStatType.value == 0 ? 'g CO₂' : 'kcal',
      ));
    }
    stats.value = newStats;
  }

  String _dateToKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Total value from chart stats (most recent 7/30 days)
  double get totalValue => chartStats.fold(0, (sum, item) => sum + item.value);
  String get totalUnit => selectedStatType.value == 0 ? 'g CO₂' : 'kcal';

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
