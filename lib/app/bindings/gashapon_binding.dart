import 'package:get/get.dart';
import 'package:walkwing/app/controllers/gashapon_machine_controller.dart';
import 'package:walkwing/app/controllers/gashapon_machine_detail_controller.dart';
import 'package:walkwing/app/data/repositories/gashapon_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class GashaponBinding extends Bindings {
  @override
  void dependencies() {
    // Register repositories
    Get
      ..lazyPut<GashaponRepository>(
        () => GashaponRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<WalletRepository>(
        () => WalletRepository(apiClient: Get.find<ApiClient>()),
      )

      // Register controllers
      ..lazyPut<GashaponMachineController>(
        () => GashaponMachineController(
          gashaponRepository: Get.find<GashaponRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      )
      ..lazyPut<GashaponMachineDetailController>(
        () => GashaponMachineDetailController(
          gashaponRepository: Get.find<GashaponRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      );
  }
}
