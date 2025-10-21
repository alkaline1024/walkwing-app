import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopRepository {
  ShopRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch all published shops
  Future<Result<List<ShopModel>>> getShops() async {
    try {
      logger.t('Fetching shops...');
      final response = await _api.apiV1ShopsGet();

      if (response.isSuccessful && response.body != null) {
        final shops = response.body!.map(ShopModel.fromApiModel).toList();
        logger.d('Fetched ${shops.length} shops');
        return Result.ok(shops);
      } else {
        // Handle 404 errors gracefully - no shops found
        if (response.statusCode == 404) {
          logger.t('No shops found (404) - returning empty list');
          return const Result.ok(<ShopModel>[]);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching shops', error: e);
      return Result.error(Exception('Failed to fetch shops: $e'));
    }
  }

  /// Fetch shop items for a specific shop using the new API endpoint
  Future<Result<List<ShopItemModel>>> getShopItemsByShopId(
    String shopId,
  ) async {
    try {
      logger.t('Fetching shop items for shop: $shopId');
      final response = await _api.apiV1ShopsShopIdShopItemsGet(shopId: shopId);

      if (response.isSuccessful && response.body != null) {
        final items = response.body!.map((item) {
          // Use the new factory method with shop information
          return ShopItemModel.withShopInfo(
            item,
            shopId,
            {'en': 'Shop'},
          );
        }).toList();
        logger.d('Fetched ${items.length} shop items for shop $shopId');
        return Result.ok(items);
      } else {
        // Handle 404 errors gracefully - no shop items found
        if (response.statusCode == 404) {
          logger.t(
            'No shop items found for shop $shopId (404) - returning empty list',
          );
          return const Result.ok(<ShopItemModel>[]);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching shop items for shop $shopId', error: e);
      return Result.error(Exception('Failed to fetch shop items: $e'));
    }
  }

  /// Redeem a shop item (placeholder - needs actual API endpoint)
  Future<Result<bool>> redeemItem({
    required String itemId,
  }) async {
    final userShopItem = await _api.apiV1ShopItemsShopItemIdPurchasePost(
      shopItemId: itemId,
    );
    if (userShopItem.isSuccessful) {
      logger
        ..d('Item redeemed successfully: $itemId')
        ..d('userShopItem: $userShopItem');
      return const Result.ok(true);
    } else {
      logger.e('Error redeeming item', error: userShopItem.error);
      return Result.error(AppException(userShopItem.error!));
    }
  }

  /// Get predefined shop categories
  List<enums.ShopPublicViewCategories> getCategories(List<ShopModel> shops) {
    // Gather all unique categories across shops
    final categories = shops
        .expand((shop) => shop.apiModel.categories)
        .toSet()
        .toList()
      ..sort((a, b) => (a.value ?? a.name).compareTo(b.value ?? b.name));
    return categories;
  }
}
