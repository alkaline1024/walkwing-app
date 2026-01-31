import 'package:flutter/material.dart';
import 'package:get/get.dart';


import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

class CoinHistoryController extends GetxController {
  CoinHistoryController({
    required this.walletRepository,
    required this.userRepository,
  });

  final WalletRepository walletRepository;
  final UserRepository userRepository;

  // Tab indices
  final RxInt selectedMainTab = 0.obs; // 0 = ประวัติเหรียญ, 1 = ประวัติสถิติ
  final RxInt selectedCoinTab = 0.obs; // 0 = WW Coins, 1 = Carbon Coins

  // Loading state
  final RxBool isLoading = false.obs;

  // Transactions
  final RxList<WalletTransaction> transactions = <WalletTransaction>[].obs;

  final RxList<Map<String, dynamic>> missedClaimItems = <Map<String, dynamic>>[
    {
      'date': DateTime(2026, 1, 29),
      'steps': 6126,
      'daysAgo': 1,
      'wwCoins': 306,
      'carbonCoins': 153,
      'isClaimed': false,
    },
    {
      'date': DateTime(2026, 1, 28),
      'steps': 6664,
      'daysAgo': 2,
      'wwCoins': 333,
      'carbonCoins': 166,
      'isClaimed': false,
    },
    {
      'date': DateTime(2026, 1, 27),
      'steps': 8581,
      'daysAgo': 3,
      'wwCoins': 429,
      'carbonCoins': 214,
      'isClaimed': false,
    },
  ].obs;
  
  @override
  void onInit() {
    super.onInit();
    
    // Refresh data when coin tab changes
    ever(selectedCoinTab, (_) => _fetchWalletTransactions());

    // Load transactions
    _fetchWalletTransactions();
  }

  Future<void> _fetchWalletTransactions() async {
    isLoading.value = true;
    try {
      final walletResult = await walletRepository.fetchWalletBalance();
      
      String? walletId;
      if (walletResult is Ok<Wallet>) {
        walletId = walletResult.value.id;
      } else {
        debugPrint('Error fetching wallet balance: ${(walletResult as Error).error}');
        return;
      }

      // 0 = WW Coins, 1 = Carbon Coins
      final result = await walletRepository.fetchWalletTransactions(
        walletId: walletId,
        page: 1,
        hasPoint: selectedCoinTab.value == 0,
        hasCarbonPoint: selectedCoinTab.value == 1,
      );

      switch (result) {
        case Ok<CustomizedPageWalletTransaction>():
          transactions.value = result.value.items;
        case Error():
          debugPrint('Error fetching transactions: ${result.error}');
          // Optionally show error snackbar here
      }
    } catch (e) {
      debugPrint('Exception fetching transactions: $e');
    }
    isLoading.value = false;
  }

  void switchMainTab(int index) {
    selectedMainTab.value = index;
  }

  void switchCoinTab(int index) {
    selectedCoinTab.value = index;
  }
}
