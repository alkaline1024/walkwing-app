import 'package:get/get.dart';
import 'package:walkwing/app/controllers/coin_history_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';

class CoinHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoinHistoryController>(
      () => CoinHistoryController(
        walletRepository: Get.find<WalletRepository>(),
        userRepository: Get.find<UserRepository>(),
        missedPointsController: Get.find<MissedPointsController>(),
      ),
    );
  }
}
