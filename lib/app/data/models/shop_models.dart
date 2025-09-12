import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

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
      final locale = Get.locale?.languageCode ?? 'en';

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

@freezed
abstract class ShopModel with _$ShopModel {
  const factory ShopModel({
    required ShopPublicView apiModel,
    required String imageUrl,
  }) = _ShopModel;

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  factory ShopModel.fromApiModel(ShopPublicView apiModel) {
    return ShopModel(
      apiModel: apiModel,
      imageUrl: '', // API doesn't provide image URL, will need to be handled
    );
  }

  /// Factory method to create ShopModel with a custom image URL
  factory ShopModel.withImageUrl(ShopPublicView apiModel, String imageUrl) {
    return ShopModel(
      apiModel: apiModel,
      imageUrl: imageUrl,
    );
  }
}

/// Extension to provide convenient access to ShopPublicView properties
extension ShopModelExtension on ShopModel {
  /// Get the underlying ShopPublicView API model
  ShopPublicView get api => apiModel;

  /// Convenience getters to access ShopPublicView properties directly
  String get id => apiModel.id;
  Object get name => apiModel.name;
  Object get description => apiModel.description;
  dynamic get categories => apiModel.categories;
  dynamic get status => apiModel.status;
  List<SocialMedia> get socialMedias => apiModel.socialMedias;
  Location get location => apiModel.location as Location;
  DateTime get createdDate => apiModel.createdDate.toLocal();
  DateTime get updatedDate => apiModel.updatedDate.toLocal();

  /// Get category names as strings (convenience method)
  List<String> get categoryNames =>
      apiModel.categories.map((c) => c.value?.toString() ?? '').toList();

  /// Get status as string (convenience method)
  String get statusName => apiModel.status.value?.toString() ?? '';
}

/// Shop item model using composition with ShopItemPublicView for DRY code
///
/// This approach ensures that when ShopItemPublicView is updated in the API,
/// ShopItemModel automatically inherits those changes without manual updates.
/// Only the additional fields (like imageUrl, shopId, shopName) need to be maintained.
@freezed
abstract class ShopItemModel with _$ShopItemModel {
  const factory ShopItemModel({
    required ShopItemPublicView apiModel,
    required String imageUrl,
    required String shopId,
    required Object shopName,
  }) = _ShopItemModel;

  factory ShopItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShopItemModelFromJson(json);

  /// Factory method to create ShopItemModel with shop information
  factory ShopItemModel.withShopInfo(
    ShopItemPublicView apiModel,
    String shopId,
    Object shopName,
  ) {
    return ShopItemModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getShopItemImageUrl(apiModel.id),
      shopId: shopId,
      shopName: shopName,
    );
  }
}

/// Extension to provide convenient access to ShopItemPublicView properties
extension ShopItemModelExtension on ShopItemModel {
  /// Get the underlying ShopItemPublicView API model
  ShopItemPublicView get api => apiModel;

  /// Convenience getters to access ShopItemPublicView properties directly
  String get id => apiModel.id;
  Object get name => apiModel.name;
  Object get description => apiModel.description;
  int get price => apiModel.point;
  double get carbonPrice => apiModel.carbonPoint;
  int get stockAmount => apiModel.stockAmount;
  int get purchaseLimit => apiModel.purchaseLimit;
  dynamic get redeemInfo => apiModel.redeemInfo;
  dynamic get status => apiModel.status;
  DateTime get createdDate => apiModel.createdDate.toLocal();
  DateTime get updatedDate => apiModel.updatedDate.toLocal();

  /// Get status as string (convenience method)
  String get statusName => apiModel.status.value?.toString() ?? '';

  /// Get name as string (convenience method)
  String get nameString =>
      (apiModel.name as Map<String, dynamic>)['en']?.toString() ?? '';

  /// Get description as string (convenience method)
  String get descriptionString =>
      (apiModel.description as Map<String, dynamic>)['en']?.toString() ?? '';

  /// Get shop name as string (convenience method)
  String get shopNameString =>
      (shopName as Map<String, dynamic>)['en']?.toString() ?? '';
}
