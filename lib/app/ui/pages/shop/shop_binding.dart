import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/ui/pages/shop/shop_controller.dart';
import 'package:walkwing/app/ui/pages/shop/shop_item_detail_controller.dart';
import 'package:walkwing/app/ui/pages/shop/shop_items_controller.dart';

class ShopBinding extends Bindings {
  @override
  void dependencies() {
    // Register repositories
    Get
      ..lazyPut<ShopRepository>(
        () => ShopRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<WalletRepository>(
        () => WalletRepository(apiClient: Get.find<ApiClient>()),
      )

      // Register controllers
      ..lazyPut<ShopController>(
        () => ShopController(shopRepository: Get.find<ShopRepository>()),
      )
      ..lazyPut<ShopItemsController>(
        () => ShopItemsController(
          shopRepository: Get.find<ShopRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      )
      ..lazyPut<ShopItemDetailController>(
        () => ShopItemDetailController(
          shopRepository: Get.find<ShopRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      );
  }
}
