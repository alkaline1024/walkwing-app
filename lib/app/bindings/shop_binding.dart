import 'package:get/get.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/controllers/shop_controller.dart';
import 'package:walkwing/app/controllers/shop_item_detail_controller.dart';
import 'package:walkwing/app/controllers/shop_items_controller.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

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
      ..lazyPut<BannerRepository>(
        () => BannerRepository(apiClient: Get.find<ApiClient>()),
      )

      // Register controllers
      ..lazyPut<ShopController>(
        () => ShopController(
          shopRepository: Get.find<ShopRepository>(),
          bannerRepository: Get.find<BannerRepository>(),
        ),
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
      )
      // Register UserProfileController for MenuModal
      ..lazyPut<UserProfileController>(
        () => UserProfileController(
          authController: Get.find<AuthController>(),
          userRepository: Get.find<UserRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      );
  }
}
