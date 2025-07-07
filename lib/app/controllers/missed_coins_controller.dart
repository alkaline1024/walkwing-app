import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

class MissedCoinsController extends GetxController {
  MissedCoinsController({required this.userRepository, required this.api});

  final UserRepository userRepository;
  final Walkwingapi api;

  final RxList<StepTransactions> missedDays = <StepTransactions>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMissedDays();
  }

  Future<void> fetchMissedDays() async {
    isLoading.value = true;
    final now = DateTime.now();
    final days = <StepTransactions>[];
    final healthTrackerId = userRepository.user?.healthTracker ?? '';
    for (var i = 1; i <= 3; i++) {
      final day = now.subtract(Duration(days: i));
      final start = DateTime(day.year, day.month, day.day);
      final end = start
          .add(const Duration(days: 1))
          .subtract(const Duration(milliseconds: 1));
      final response = await api.apiV1HealthsHealthTrackerIdTransactionsGet(
        healthTrackerId: healthTrackerId,
        startedDate: DateFormat('yyyy-MM-dd').format(start),
        endedDate: DateFormat('yyyy-MM-dd').format(end),
        page: 0,
        size: 1,
      );
      var steps = 0;
      var claimed = false;
      var coins = 0;
      if (response.isSuccessful &&
          response.body != null &&
          response.body!.items.isNotEmpty) {
        final tx = response.body!.items.first;
        steps = tx.steps;
        claimed = tx.sourceId ==
            'claimed'; // TODO: Adjust this logic based on actual API
        coins = 100; // TODO: Replace with actual coins logic
      }
      days.add(
        StepTransactions(
          date: start,
          steps: steps,
          canClaim: steps >= 10000 && !claimed, // Example threshold
          claimed: claimed,
          coins: coins,
        ),
      );
    }
    missedDays.value = days;
    isLoading.value = false;
  }

  Future<void> claimDay(StepTransactions day) async {
    // TODO: Implement actual claim API call
    day.claimed = true;
    update();
  }
}

class StepTransactions {
  StepTransactions({
    required this.date,
    required this.steps,
    required this.canClaim,
    required this.claimed,
    required this.coins,
  });
  final DateTime date;
  final int steps;
  final bool canClaim;
  bool claimed;
  final int coins;
}
