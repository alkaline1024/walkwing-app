import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';


import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

class CoinHistoryController extends GetxController {
  CoinHistoryController({
    required WalletRepository walletRepository,
    required UserRepository userRepository,
    required MissedPointsController missedPointsController,
  })  : _walletRepository = walletRepository,
        _userRepository = userRepository,
        _missedPointsController = missedPointsController;

  final WalletRepository _walletRepository;
  final UserRepository _userRepository;
  final MissedPointsController _missedPointsController;

  // Tab indices
  final RxInt selectedMainTab = 0.obs; // 0 = ประวัติเหรียญ, 1 = ประวัติสถิติ
  final RxInt selectedCoinTab = 0.obs; // 0 = WW Coins, 1 = Carbon Coins

  // Loading state
  final RxBool isLoading = false.obs;

  // Transactions
  final RxList<WalletTransaction> transactions = <WalletTransaction>[].obs;
  
  // Pagination
  final RxInt currentPage = 1.obs;
  final RxInt totalPages = 1.obs;
  final int pageSize = 20;

  /// Returns only missed days that can still be claimed
  List<StepTransactions> get claimableMissedDays =>
      _missedPointsController.missedDays.where((day) => day.canClaim).toList();

  @override
  void onInit() {
    super.onInit();
    
    // Refresh data when coin tab changes
    ever(selectedCoinTab, (_) => _fetchWalletTransactions());

    // Load transactions
    _fetchWalletTransactions();
    _fetchMissedDays();
  }

  Future<void> _fetchMissedDays() async {
    await _missedPointsController.fetchMissedDays();
  }

  Future<Result<void>> claimMissedDay(StepTransactions day) async {
    final result = await _missedPointsController.claimDay(day);
    // Refresh wallet balance after claiming
    await _fetchWalletTransactions();
    return result;
  }

  Future<void> _fetchWalletTransactions() async {
    isLoading.value = true;
    try {
      final walletResult = await _walletRepository.fetchWalletBalance();
      
      String? walletId;
      if (walletResult is Ok<Wallet>) {
        walletId = walletResult.value.id;
      } else {
        debugPrint('Error fetching wallet balance: ${(walletResult as Error).error}');
        return;
      }

      // 0 = WW Coins, 1 = Carbon Coins
      final result = await _walletRepository.fetchWalletTransactions(
        walletId: walletId,
        page: currentPage.value,
        size: pageSize,
        hasPoint: selectedCoinTab.value == 0,
        hasCarbonPoint: selectedCoinTab.value == 1,
      );

      switch (result) {
        case Ok<CustomizedPageWalletTransaction>():
          transactions.value = result.value.items;
          final total = result.value.total as int? ?? 0;
          totalPages.value = (total / pageSize).ceil();
        case Error():
          debugPrint('Error fetching transactions: ${result.error}');
          // Optionally show error snackbar here
      }
    } catch (e) {
      debugPrint('Exception fetching transactions: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  void loadPage(int page) {
    currentPage.value = page;
    _fetchWalletTransactions();
  }

  void switchMainTab(int index) {
    selectedMainTab.value = index;
  }

  void switchCoinTab(int index) {
    selectedCoinTab.value = index;
    currentPage.value = 1;
  }
}
