import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

part 'shop_models.freezed.dart';
part 'shop_models.g.dart';

/// Extension to handle localized names from API models
///
/// This extension works with the API models that return `name` and `description` as `Object` type.
/// The API is designed to handle localized content with language keys (en, th, zh, ms).
///
/// Usage examples:
///
/// 1. In UI widgets, use the extension method:
///    ```dart
///    Text(shop.name.getLocalizedName())
///    ```
///
/// 2. For programmatic access with a specific locale:
///    ```dart
///    String name = shop.name.getLocalizedNameByLocale('th');
///    ```
///
/// 3. The system automatically uses Get.deviceLocale to determine the user's language preference.
///
/// 4. API response example:
///    ```json
///    {
///      "name": {
///        "en": "Coffee Shop",
///        "th": "ร้านกาแฟ",
///        "zh": "咖啡店",
///        "ms": "Kedai Kopi"
///      }
///    }
///    ```
extension LocalizedNameExtension on Object {
  String getLocalizedName() {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;
      final locale = Get.deviceLocale?.languageCode ?? 'en';

      // Try to get the localized name based on device locale
      switch (locale) {
        case 'th':
          return map['th']?.toString() ?? map['en']?.toString() ?? '';
        case 'zh':
          return map['zh']?.toString() ?? map['en']?.toString() ?? '';
        case 'ms':
          return map['ms']?.toString() ?? map['en']?.toString() ?? '';
        case 'en':
        default:
          return map['en']?.toString() ?? '';
      }
    }

    // Fallback to string representation
    return toString();
  }

  String getLocalizedNameByLocale(String locale) {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;

      switch (locale) {
        case 'th':
          return map['th']?.toString() ?? map['en']?.toString() ?? '';
        case 'zh':
          return map['zh']?.toString() ?? map['en']?.toString() ?? '';
        case 'ms':
          return map['ms']?.toString() ?? map['en']?.toString() ?? '';
        case 'en':
        default:
          return map['en']?.toString() ?? '';
      }
    }

    return toString();
  }
}

/// Model for shop reference in shop items
@freezed
abstract class ShopReference with _$ShopReference {
  const factory ShopReference({
    required String attr,
  }) = _ShopReference;

  factory ShopReference.fromJson(Map<String, dynamic> json) =>
      _$ShopReferenceFromJson(json);

  factory ShopReference.fromApiModel(ShopItem$Shop apiModel) {
    return ShopReference(attr: apiModel.attr);
  }

  factory ShopReference.fromJsonSafe(Map<String, dynamic> json) {
    return ShopReference(
      attr: json['attr']?.toString() ?? '',
    );
  }
}

/// Model for created by reference in shop items
@freezed
abstract class CreatedByReference with _$CreatedByReference {
  const factory CreatedByReference({
    required String attr,
  }) = _CreatedByReference;

  factory CreatedByReference.fromJson(Map<String, dynamic> json) =>
      _$CreatedByReferenceFromJson(json);

  factory CreatedByReference.fromApiModel(ShopItem$CreatedBy apiModel) {
    return CreatedByReference(attr: apiModel.attr);
  }

  factory CreatedByReference.fromJsonSafe(Map<String, dynamic> json) {
    return CreatedByReference(
      attr: json['attr']?.toString() ?? '',
    );
  }
}

/// Model for updated by reference in shop items
@freezed
abstract class UpdatedByReference with _$UpdatedByReference {
  const factory UpdatedByReference({
    required String attr,
  }) = _UpdatedByReference;

  factory UpdatedByReference.fromJson(Map<String, dynamic> json) =>
      _$UpdatedByReferenceFromJson(json);

  factory UpdatedByReference.fromApiModel(ShopItem$UpdatedBy apiModel) {
    return UpdatedByReference(attr: apiModel.attr);
  }

  factory UpdatedByReference.fromJsonSafe(Map<String, dynamic> json) {
    return UpdatedByReference(
      attr: json['attr']?.toString() ?? '',
    );
  }
}

/// Cleaned shop item data model for safe parsing
@freezed
abstract class CleanedShopItemData with _$CleanedShopItemData {
  const factory CleanedShopItemData({
    required String id,
    required Object name,
    required Object description,
    required int price,
    required int stockAmount,
    required int purchaseLimit,
    required String status,
    required String imageUrl,
    required ShopReference shop,
    required CreatedByReference createdBy,
    required UpdatedByReference updatedBy,
    required DateTime createdDate,
    required DateTime updatedDate,
  }) = _CleanedShopItemData;

  factory CleanedShopItemData.fromJson(Map<String, dynamic> json) =>
      _$CleanedShopItemDataFromJson(json);

  factory CleanedShopItemData.fromRawJson(Map<String, dynamic> json) {
    return CleanedShopItemData(
      id: json['id']?.toString() ?? 'unknown-id',
      name: json['name'] as Object? ?? {'en': 'Unknown Item'},
      description:
          json['description'] as Object? ?? {'en': 'No description available'},
      price: (json['price'] as num?)?.toInt() ?? 0,
      stockAmount: (json['stock_amount'] as num?)?.toInt() ?? 0,
      purchaseLimit: (json['purchase_limit'] as num?)?.toInt() ?? 0,
      status: json['status']?.toString() ?? 'unknown',
      imageUrl: json['image_url']?.toString() ?? '',
      shop: ShopReference.fromJsonSafe(
        json['shop'] as Map<String, dynamic>? ?? {},
      ),
      createdBy: CreatedByReference.fromJsonSafe(
        json['created_by'] as Map<String, dynamic>? ?? {},
      ),
      updatedBy: UpdatedByReference.fromJsonSafe(
        json['updated_by'] as Map<String, dynamic>? ?? {},
      ),
      createdDate: json['created_date'] != null
          ? DateTime.tryParse(json['created_date'].toString()) ?? DateTime.now()
          : DateTime.now(),
      updatedDate: json['updated_date'] != null
          ? DateTime.tryParse(json['updated_date'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}

/// Shop model using the API model directly
@freezed
abstract class ShopModel with _$ShopModel {
  const factory ShopModel({
    required String id,
    required Object name,
    required Object description,
    required List<String> categories,
    required String status,
    required String imageUrl,
    required DateTime createdDate,
    required DateTime updatedDate,
  }) = _ShopModel;

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  factory ShopModel.fromApiModel(ShopPublicView apiModel) {
    return ShopModel(
      id: apiModel.id,
      name: apiModel.name,
      description: apiModel.description,
      categories: apiModel.categories.map((c) => c.name).toList(),
      status: apiModel.status.name,
      imageUrl: '', // API doesn't provide image URL, will need to be handled
      createdDate: apiModel.createdDate,
      updatedDate: apiModel.updatedDate,
    );
  }
}

/// Shop item model using the new API model
@freezed
abstract class ShopItemModel with _$ShopItemModel {
  const factory ShopItemModel({
    required String id,
    required Object name,
    required Object description,
    required int price,
    required double carbonPrice,
    required int stockAmount,
    required int purchaseLimit,
    required String status,
    required String imageUrl,
    required String shopId,
    required Object shopName,
    required DateTime createdDate,
    required DateTime updatedDate,
  }) = _ShopItemModel;

  factory ShopItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShopItemModelFromJson(json);

  factory ShopItemModel.fromApiModel(ShopItemPublicView apiModel) {
    return ShopItemModel(
      id: apiModel.id,
      name: apiModel.name,
      description: apiModel.description,
      price: apiModel.price,
      carbonPrice: apiModel.carbonPrice,
      stockAmount: apiModel.stockAmount,
      purchaseLimit: apiModel.purchaseLimit,
      status: apiModel.status.name,
      imageUrl: '', // API doesn't provide image URL, will need to be handled
      shopId: '', // This will be set when loading items for a specific shop
      shopName: {'en': 'Shop'}, // Default name since API doesn't provide it
      createdDate: apiModel.createdDate,
      updatedDate: apiModel.updatedDate,
    );
  }

  /// Safe factory method that handles potential null values from API
  factory ShopItemModel.fromJsonSafe(Map<String, dynamic> json) {
    try {
      return ShopItemModel(
        id: json['id']?.toString() ?? '',
        name: json['name'] as Object? ?? {},
        description: json['description'] as Object? ?? {},
        price: (json['price'] as num?)?.toInt() ?? 0,
        carbonPrice: (json['carbon_price'] as num?)?.toDouble() ?? 0.0,
        stockAmount: (json['stock_amount'] as num?)?.toInt() ?? 0,
        purchaseLimit: (json['purchase_limit'] as num?)?.toInt() ?? 0,
        status: json['status']?.toString() ?? 'unknown',
        imageUrl: '', // API doesn't provide image URL, will need to be handled
        shopId: json['shop']?['attr']?.toString() ?? '',
        shopName: {'en': 'Shop'}, // Default name since API doesn't provide it
        createdDate: json['created_date'] != null
            ? DateTime.tryParse(json['created_date'].toString()) ??
                DateTime.now()
            : DateTime.now(),
        updatedDate: json['updated_date'] != null
            ? DateTime.tryParse(json['updated_date'].toString()) ??
                DateTime.now()
            : DateTime.now(),
      );
    } catch (e) {
      // Return a default item if parsing fails
      return ShopItemModel(
        id: 'error-${DateTime.now().millisecondsSinceEpoch}',
        name: {'en': 'Error loading item'},
        description: {'en': 'Failed to load item details'},
        price: 0,
        carbonPrice: 0,
        stockAmount: 0,
        purchaseLimit: 0,
        status: 'error',
        imageUrl: '',
        shopId: '',
        shopName: {'en': 'Unknown Shop'},
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
      );
    }
  }
}

@freezed
abstract class ShopCategoryModel with _$ShopCategoryModel {
  const factory ShopCategoryModel({
    required String id,
    required Object name,
    required String icon,
  }) = _ShopCategoryModel;

  factory ShopCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ShopCategoryModelFromJson(json);
}

@freezed
abstract class ShopState with _$ShopState {
  const factory ShopState({
    @Default([]) List<ShopModel> shops,
    @Default([]) List<ShopItemModel> items,
    @Default([]) List<ShopCategoryModel> categories,
    @Default(0) int selectedCategoryIndex,
    @Default('') String searchQuery,
    @Default(false) bool isLoading,
    @Default(null) String? error,
  }) = _ShopState;

  factory ShopState.initial() => const ShopState();
}
