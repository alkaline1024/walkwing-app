import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class BackpackRepository {
  BackpackRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch user's purchased items (backpack items)
  Future<Result<List<BackpackItemModel>>> getUserBackpackItems({
    int page = 0,
    int size = 20,
  }) async {
    try {
      logger.t('Fetching user backpack items...');
      final response = await _api.apiV1UserShopItemsGet(
        page: page,
        size: size,
      );

      if (response.isSuccessful && response.body != null) {
        final items =
            response.body!.items.map(BackpackItemModel.fromApiModel).toList();
        logger.d('Fetched ${items.length} backpack items');
        return Result.ok(items);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching backpack items', error: e);
      return Result.error(Exception('Failed to fetch backpack items: $e'));
    }
  }

  /// Redeem a backpack item
  Future<Result<BackpackItemModel>> redeemBackpackItem(String itemId) async {
    try {
      logger.t('Redeeming backpack item: $itemId');
      final response = await _api.apiV1UserShopItemsUserShopItemIdRedeemPost(
        userShopItemId: itemId,
      );

      if (response.isSuccessful && response.body != null) {
        final redeemedItem = BackpackItemModel.fromApiModel(response.body!);
        logger.d('Successfully redeemed item: $itemId');
        return Result.ok(redeemedItem);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error redeeming backpack item', error: e);
      return Result.error(Exception('Failed to redeem item: $e'));
    }
  }

  /// Get fallback backpack items for testing/demo
  List<BackpackItemModel> getFallbackBackpackItems() {
    return [
      BackpackItemModel(
        id: 'demo-1',
        itemName: 'Sample Item 1',
        itemDescription: 'This is a sample purchased item for demonstration',
        price: 100,
        carbonPrice: 10,
        shopName: 'Sample Shop',
        shopId: 'sample-shop-1',
        purchaseDate: DateTime.now().subtract(const Duration(days: 2)),
        isRedeemed: false,
        redeemMethod: 'Redeem by yourself',
        shippingStatus: 'Pending',
      ),
      BackpackItemModel(
        id: 'demo-2',
        itemName: 'Sample Item 2',
        itemDescription: 'Another sample purchased item for demonstration',
        price: 200,
        carbonPrice: 20,
        shopName: 'Sample Shop',
        shopId: 'sample-shop-1',
        purchaseDate: DateTime.now().subtract(const Duration(days: 1)),
        isRedeemed: true,
        redeemMethod: 'Redeemed',
        shippingStatus: 'Shipped',
        redeemedDate: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      BackpackItemModel(
        id: 'demo-3',
        itemName: 'Sample Item 3',
        itemDescription: 'A third sample item with different redeem method',
        price: 150,
        carbonPrice: 15,
        shopName: 'Another Shop',
        shopId: 'sample-shop-2',
        purchaseDate: DateTime.now().subtract(const Duration(hours: 12)),
        isRedeemed: false,
        redeemMethod: 'Redeem by staff',
        shippingStatus: 'Processing',
      ),
    ];
  }
}
