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
  Future<Result<List<BackpackShopItemModel>>> getUserBackpackShopItems({
    int page = 1,
    int size = 20,
  }) async {
    try {
      logger.t('Fetching user backpack items...');
      final response = await _api.apiV1UserShopItemsGet(
        page: page,
        size: size,
      );

      if (response.isSuccessful && response.body != null) {
        final items = response.body!.items
            .map(BackpackShopItemModel.fromApiModel)
            .toList();
        logger.d('Fetched ${items.length} backpack items');
        return Result.ok(items);
      } else {
        // Handle 404 errors gracefully - no backpack items found
        if (response.statusCode == 404) {
          logger.t('No backpack items found (404) - returning empty list');
          return const Result.ok(<BackpackItemModel>[]);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching backpack items', error: e);
      return Result.error(Exception('Failed to fetch backpack items: $e'));
    }
  }

  /// Request to self redeem a backpack shop item
  Future<Result<BackpackShopItemModel>> requestToRedeemBackpackShopItem(
    String itemId,
  ) async {
    try {
      logger.t('Requesting to redeem backpack shop item: $itemId');
      final response =
          await _api.apiV1UserShopItemsUserShopItemIdRequestToRedeemPost(
        userShopItemId: itemId,
      );

      if (response.isSuccessful && response.body != null) {
        final redeemedItem = BackpackShopItemModel.fromApiModel(response.body!);
        logger.d('Successfully request to redeem backpack shop item: $itemId');
        return Result.ok(redeemedItem);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error requesting to redeem backpack shop item', error: e);
      return Result.error(
        Exception('Failed to request to redeem backpack shop item: $e'),
      );
    }
  }

  /// Request to qr code scan for staff redeem of a backpack shop item
  Future<Result<RequestToScanShopItemResponseModel>>
      requestToScanBackpackShopItem(
    String itemId,
  ) async {
    try {
      logger.t('Requesting to qr code scan for backpack shop item: $itemId');
      final response =
          await _api.apiV1UserShopItemsUserShopItemIdRequestToScanPost(
        userShopItemId: itemId,
      );

      if (response.isSuccessful && response.body != null) {
        final scanResponse =
            RequestToScanShopItemResponseModel.fromApiModel(response.body!);
        logger.d(
          'Successfully requested qr code scan for backpack shop item: $itemId',
        );
        return Result.ok(scanResponse);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e(
        'Error requesting qr code scan for backpack shop item',
        error: e,
      );
      return Result.error(
        Exception('Failed to request qr code scan for backpack shop item: $e'),
      );
    }
  }

  /// Request to ship a backpack shop item
  Future<Result<BackpackShopItemModel>> requestToShipBackpackShopItem(
    String itemId, {
    required String name,
    required String phone,
    required Address address,
  }) async {
    try {
      logger.t('Requesting to ship backpack shop item: $itemId');
      final response =
          await _api.apiV1UserShopItemsUserShopItemIdRequestToShipPost(
        userShopItemId: itemId,
        body: RecipientInfo(name: name, phone: phone, address: address),
      );

      if (response.isSuccessful && response.body != null) {
        final updatedItem = BackpackShopItemModel.fromApiModel(response.body!);
        logger.d('Successfully requested to ship backpack shop item: $itemId');
        return Result.ok(updatedItem);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error requesting to ship shop item', error: e);
      return Result.error(
        Exception('Failed to request to ship backpack shop item: $e'),
      );
    }
  }
}
