import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
import 'package:walkwing/app/utils/result.dart';

class MockBackpackRepository extends GetxController
    implements BackpackRepository {
  @override
  Future<Result<List<BackpackItemModel>>> getUserBackpackItems({
    int page = 0,
    int size = 20,
  }) async {
    // Return mock data
    final items = [
      BackpackItemModel(
        id: 'test-1',
        itemName: 'Test Item 1',
        itemDescription: 'Test description 1',
        price: 100,
        carbonPrice: 10,
        shopName: 'Test Shop',
        shopId: 'shop-1',
        purchaseDate: DateTime.now(),
        isRedeemed: false,
        redeemMethod: 'Redeem by yourself',
        shippingStatus: 'Pending',
      ),
      BackpackItemModel(
        id: 'test-2',
        itemName: 'Test Item 2',
        itemDescription: 'Test description 2',
        price: 200,
        carbonPrice: 20,
        shopName: 'Test Shop',
        shopId: 'shop-1',
        purchaseDate: DateTime.now().subtract(const Duration(days: 1)),
        isRedeemed: true,
        redeemMethod: 'Redeemed',
        shippingStatus: 'Shipped',
        redeemedDate: DateTime.now().subtract(const Duration(hours: 6)),
      ),
    ];
    return Result.ok(items);
  }

  @override
  Future<Result<BackpackItemModel>> redeemBackpackItem(String itemId) async {
    // Mock redemption
    final item = BackpackItemModel(
      id: itemId,
      itemName: 'Test Item',
      itemDescription: 'Test description',
      price: 100,
      carbonPrice: 10,
      shopName: 'Test Shop',
      shopId: 'shop-1',
      purchaseDate: DateTime.now(),
      isRedeemed: true,
      redeemMethod: 'Redeemed',
      shippingStatus: 'Shipped',
      redeemedDate: DateTime.now(),
    );
    return Result.ok(item);
  }

  @override
  List<BackpackItemModel> getFallbackBackpackItems() {
    return [
      BackpackItemModel(
        id: 'fallback-1',
        itemName: 'Fallback Item',
        itemDescription: 'Fallback description',
        price: 50,
        carbonPrice: 5,
        shopName: 'Fallback Shop',
        shopId: 'fallback-shop',
        purchaseDate: DateTime.now(),
        isRedeemed: false,
        redeemMethod: 'Redeem by yourself',
        shippingStatus: 'Pending',
      ),
    ];
  }
}

void main() {
  group('BackpackController', () {
    late BackpackController controller;
    late MockBackpackRepository mockRepository;

    setUp(() {
      mockRepository = MockBackpackRepository();
      controller = BackpackController(backpackRepository: mockRepository);
    });

    tearDown(Get.reset);

    test('should load backpack items on init', () async {
      // Act
      await controller.loadBackpackItems();

      // Assert
      expect(controller.items.length, 2);
      expect(controller.items[0].itemName, 'Test Item 1');
      expect(controller.items[1].itemName, 'Test Item 2');
    });

    test('should filter items by search query', () async {
      // Arrange
      await controller.loadBackpackItems();
      controller.searchQuery.value = 'Test Item 1';

      // Act
      final filteredItems = controller.filteredItems;

      // Assert
      expect(filteredItems.length, 1);
      expect(filteredItems[0].itemName, 'Test Item 1');
    });

    test('should filter items by redeem method', () async {
      // Arrange
      await controller.loadBackpackItems();
      controller.selectedRedeemMethod.value = 'Redeem by yourself';

      // Act
      final filteredItems = controller.filteredItems;

      // Assert
      expect(filteredItems.length, 1);
      expect(filteredItems[0].redeemMethod, 'Redeem by yourself');
    });

    test('should get available redeem methods', () async {
      // Arrange
      await controller.loadBackpackItems();

      // Act
      final methods = controller.availableRedeemMethods;

      // Assert
      expect(methods.length, 2);
      expect(methods.contains('Redeem by yourself'), true);
      expect(methods.contains('Redeemed'), true);
    });

    test('should get available shipping statuses', () async {
      // Arrange
      await controller.loadBackpackItems();

      // Act
      final statuses = controller.availableShippingStatuses;

      // Assert
      expect(statuses.length, 2);
      expect(statuses.contains('Pending'), true);
      expect(statuses.contains('Shipped'), true);
    });

    test('should clear filters', () async {
      // Arrange
      await controller.loadBackpackItems();
      controller.searchQuery.value = 'test';
      controller.selectedRedeemMethod.value = 'test';
      controller.selectedShippingStatus.value = 'test';

      // Act
      controller.clearFilters();

      // Assert
      expect(controller.searchQuery.value, '');
      expect(controller.selectedRedeemMethod.value, '');
      expect(controller.selectedShippingStatus.value, '');
    });

    test('should get item by ID', () async {
      // Arrange
      await controller.loadBackpackItems();

      // Act
      final item = controller.getItemById('test-1');

      // Assert
      expect(item, isNotNull);
      expect(item!.itemName, 'Test Item 1');
    });

    test('should return null for non-existent item ID', () async {
      // Arrange
      await controller.loadBackpackItems();

      // Act
      final item = controller.getItemById('non-existent');

      // Assert
      expect(item, isNull);
    });
  });
}
