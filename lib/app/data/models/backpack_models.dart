import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'backpack_models.freezed.dart';
part 'backpack_models.g.dart';

/// Backpack item model that composes the swagger `UserShopItem` and
/// adds a few convenience fields (e.g., computed image URL).
@freezed
abstract class BackpackItemModel with _$BackpackItemModel {
  const factory BackpackItemModel({
    required UserShopItem apiModel,
    required String imageUrl,
  }) = _BackpackItemModel;

  factory BackpackItemModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackItemModelFromJson(json);

  /// Factory to create from API model and compute image URL
  factory BackpackItemModel.fromApiModel(UserShopItem apiModel) {
    final shopItemId = apiModel.shopItem.id;
    return BackpackItemModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getShopItemImageUrl(shopItemId),
    );
  }
}

/// Convenience accessors for UI and filtering
extension BackpackItemModelExtension on BackpackItemModel {
  // Underlying API model
  UserShopItem get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;
  String get shopId => apiModel.shop.id;

  // Localized fields from snapshot
  String get itemName => apiModel.shopItemSnapshot.name.getLocalizedName();
  String get itemDescription =>
      apiModel.shopItemSnapshot.description.getLocalizedName();

  // Numbers from snapshot
  int get price => apiModel.shopItemSnapshot.price;
  double get carbonPrice => apiModel.shopItemSnapshot.carbonPrice;

  // Dates
  DateTime get purchaseDate => apiModel.createdDate;
  DateTime? get redeemedDate {
    final value = apiModel.redeemedDate;
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  // Status
  bool get isRedeemable => apiModel.shopItem.redeemInfo != null;
  bool get isRedeemed => apiModel.redeemed;
  // String get redeemMethod => isRedeemed ? 'Redeemed' : 'Redeem by yourself';
  String get redeemMethod {
    final info = apiModel.shopItem.redeemInfo;
    if (info is RedeemInfo) {
      final method = info.method.toString();
      if (method == 'scan') {
        return 'Redeem by staff';
      }
      if (method == 'self_redeem') {
        return 'Redeem by yourself';
      }
    }
    return 'Unredeemable (Shippable Items)';
  }

  bool get isRedeemByYourself => redeemMethod == 'self_redeem';
  String get shippingStatus => isRedeemed ? 'Shipped' : 'Pending';

  // Redeem location
  Location? get redeemLocation {
    final info = apiModel.shopItem.redeemInfo;
    if (info is RedeemInfo) {
      return info.location;
    }
    return null;
  }

  double? get redeemLocationLatitude => redeemLocation?.latitude as double?;
  double? get redeemLocationLongitude => redeemLocation?.longitude as double?;
  String? get redeemLocationAddress => redeemLocation?.address as String?;
  double? get redeemLocationRadius => redeemLocation?.radius as double?;
  String? get redeemLocationUrl => redeemLocation?.locationUrl as String?;

  // Display shop name; fallback to id when actual name not available in payload
  String get shopNameDisplay => apiModel.shop.name.getLocalizedName();

  // Other
  String? get redeemedBy => apiModel.redeemedBy?.toString();
}
