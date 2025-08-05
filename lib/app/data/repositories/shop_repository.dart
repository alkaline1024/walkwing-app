import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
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
          final shopItem = ShopItemModel.fromApiModel(item);
          // Set the shop ID for each item
          return shopItem.copyWith(shopId: shopId);
        }).toList();
        logger.d('Fetched ${items.length} shop items for shop $shopId');
        return Result.ok(items);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching shop items for shop $shopId', error: e);
      return Result.error(Exception('Failed to fetch shop items: $e'));
    }
  }

  /// Fetch all shop items (legacy method - kept for backward compatibility)
  Future<Result<List<ShopItemModel>>> getShopItems() async {
    try {
      logger.t('Fetching all shop items...');
      final response = await _api.apiV1ShopItemsGet();

      if (response.isSuccessful && response.body != null) {
        try {
          // First try the regular deserialization
          final items = response.body!
              .map((item) => ShopItemModel.fromJson(item.toJson()))
              .toList();
          logger.d('Fetched ${items.length} shop items');
          return Result.ok(items);
        } catch (deserializationError) {
          logger.e(
            'Error deserializing shop items with fromApiModel, trying raw JSON approach',
            error: deserializationError,
          );

          // Try using raw JSON with null safety
          try {
            // Get the raw JSON response and clean it
            final rawJsonList = response.body!
                .map((item) => _cleanShopItemJson(item.toJson()))
                .toList();
            final items =
                rawJsonList.map(_convertCleanedDataToShopItem).toList();
            logger.d(
              'Fetched ${items.length} shop items using raw JSON approach',
            );
            return Result.ok(items);
          } catch (rawJsonError) {
            logger.e(
              'Error with raw JSON approach, trying manual parsing',
              error: rawJsonError,
            );

            // Last resort: manual parsing with extensive error handling
            try {
              final items = <ShopItemModel>[];
              for (final item in response.body!) {
                try {
                  final json = item.toJson();
                  final cleanedData = _cleanShopItemJson(json);
                  final shopItem = _convertCleanedDataToShopItem(cleanedData);
                  items.add(shopItem);
                } catch (itemError) {
                  logger.w(
                    'Failed to parse individual shop item, skipping: $itemError',
                  );
                  // Continue with other items instead of failing completely
                }
              }
              logger.d(
                'Successfully parsed ${items.length} shop items with manual approach',
              );
              return Result.ok(items);
            } catch (manualError) {
              logger.e('All parsing approaches failed', error: manualError);
              return Result.error(
                Exception(
                  'Failed to parse shop items after multiple attempts: $manualError',
                ),
              );
            }
          }
        }
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching shop items', error: e);
      return Result.error(Exception('Failed to fetch shop items: $e'));
    }
  }

  /// Convert CleanedShopItemData to ShopItemModel
  ShopItemModel _convertCleanedDataToShopItem(CleanedShopItemData cleanedData) {
    return ShopItemModel(
      id: cleanedData.id,
      name: cleanedData.name,
      description: cleanedData.description,
      price: cleanedData.price,
      carbonPrice:
          0, // Default value since CleanedShopItemData doesn't have this field
      stockAmount: cleanedData.stockAmount,
      purchaseLimit: cleanedData.purchaseLimit,
      status: cleanedData.status,
      imageUrl: cleanedData.imageUrl,
      shopId: cleanedData.shop.attr,
      shopName: {'en': 'Shop'}, // Default name since API doesn't provide it
      createdDate: cleanedData.createdDate,
      updatedDate: cleanedData.updatedDate,
    );
  }

  /// Clean shop item JSON by replacing null values with appropriate defaults
  CleanedShopItemData _cleanShopItemJson(Map<String, dynamic> json) {
    return CleanedShopItemData.fromRawJson(json);
  }

  /// Redeem a shop item (placeholder - needs actual API endpoint)
  Future<Result<bool>> redeemItem({
    required String itemId,
    required int price,
  }) async {
    try {
      logger.t('Redeeming item: $itemId for $price coins');

      // TODO: Replace with actual redemption API call
      await Future<void>.delayed(const Duration(seconds: 1));

      logger.d('Item redeemed successfully: $itemId');
      return const Result.ok(true);
    } catch (e) {
      logger.e('Error redeeming item', error: e);
      return Result.error(Exception('Failed to redeem item: $e'));
    }
  }

  /// Get predefined shop categories
  List<ShopCategoryModel> getCategories() {
    return [
      const ShopCategoryModel(
        id: 'food',
        name: 'Food',
        icon: 'restaurant',
      ),
      const ShopCategoryModel(
        id: 'drink',
        name: 'Drink',
        icon: 'local_drink',
      ),
      const ShopCategoryModel(
        id: 'shopping',
        name: 'Shopping',
        icon: 'shopping_cart',
      ),
      const ShopCategoryModel(
        id: 'entertain',
        name: 'Entertain',
        icon: 'movie',
      ),
      const ShopCategoryModel(
        id: 'travel',
        name: 'Travel',
        icon: 'flight',
      ),
    ];
  }
}
