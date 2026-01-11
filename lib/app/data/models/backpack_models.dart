import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'backpack_models.freezed.dart';
part 'backpack_models.g.dart';

// ------------------------ Backpack Shop Item Model ------------------------

/// Backpack item model that composes the swagger `UserShopItemPublicView` and
/// adds a few convenience fields (e.g., computed image URL).
@freezed
abstract class BackpackItemModel with _$BackpackItemModel {
  const factory BackpackItemModel({
    required UserShopItemPublicView apiModel,
    required String imageUrl,
  }) = _BackpackItemModel;

  factory BackpackItemModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackItemModelFromJson(json);

  /// Factory to create from API model and compute image URL
  factory BackpackItemModel.fromApiModel(UserShopItemPublicView apiModel) {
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
  UserShopItemPublicView get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;
  String get shopId => apiModel.shop.id;

  // Localized fields from snapshot
  String get itemName => apiModel.shopItemSnapshot.name.getLocalizedName();
  String get itemDescription =>
      apiModel.shopItemSnapshot.description.getLocalizedName();

  // Numbers from snapshot
  int get price => apiModel.shopItemSnapshot.point;
  double get carbonPrice => apiModel.shopItemSnapshot.carbonPoint;

  // Dates
  DateTime get purchaseDate => apiModel.createdDate.toLocal();
  DateTime? get redeemedDate {
    final value = apiModel.redeemedDate;
    if (value == null) return null;
    if (value is DateTime) return value.toLocal();
    if (value is String) {
      return DateTime.tryParse(value)?.toLocal();
    }
    return null;
  }

  DateTime? get redeemCodeExpiredDate {
    final value = apiModel.redeemCodeExpiredDate;
    if (value == null) return null;
    if (value is DateTime) return value.toLocal();
    if (value is String) {
      return DateTime.tryParse(value)?.toLocal();
    }
    return null;
  }

  // Redeem information
  RedeemInfo get redeemInfo => RedeemInfo.fromJson(
        apiModel.shopItem.redeemInfo as Map<String, dynamic>,
      );
  // Self Redeem code
  String? get redeemCode => apiModel.redeemCode as String?;

  // Shipping infomation
  ShippingInfo get shippingInfo => ShippingInfo.fromJson(
        apiModel.shippingInfo as Map<String, dynamic>,
      );

  // Status
  bool get isRedeemable => apiModel.shopItem.redeemInfo != null;
  bool get isShippable => apiModel.shopItem.deliveryMethod == 'shipping';
  bool get isRedeemed => apiModel.redeemed;
  String get redeemMethod {
    if (isRedeemable) {
      if (redeemInfo.method == RedeemInfoMethod.selfRedeem) {
        return 'Redeem by yourself';
      } else {
        return 'Redeem by staff';
      }
    } else if (isShippable) {
      return 'Shippable Items';
    } else {
      return 'Unredeemable';
    }
  }

  bool get isRedeemByYourself => redeemMethod == 'Redeem by yourself';

  bool get isShippingRequested => apiModel.shippingInfo != null;
  String get shippingStatus {
    if (apiModel.shippingInfo == null) {
      return 'Waiting for request to ship';
    } else if (shippingInfo.status == ShippingInfoStatus.shipped) {
      return 'Shipping In Progress';
    } else if (shippingInfo.status == ShippingInfoStatus.received) {
      return 'Shipping Completed';
    } else {
      return 'Shipping Requested';
    }
  }

  // Redeem location
  Location? get redeemLocation {
    if (isRedeemable) {
      final locationJson = Location.fromJson(
        redeemInfo.location as Map<String, dynamic>,
      );
      return locationJson;
    }
    return null;
  }

  double? get redeemLocationLatitude => redeemLocation?.latitude as double?;
  double? get redeemLocationLongitude => redeemLocation?.longitude as double?;
  String? get redeemLocationAddress => redeemLocation?.address as String?;
  double? get redeemLocationRadius => redeemLocation?.radius as double?;
  String? get redeemLocationUrl => redeemLocation?.locationUrl as String?;

  // Tracking Number
  String? get trackingNumber => apiModel.shippingInfo != null
      ? shippingInfo.trackingNumber as String?
      : null;

  // Display shop name; fallback to id when actual name not available in payload
  String get shopNameDisplay => apiModel.shop.name.getLocalizedName();

  // Other
  // String? get redeemedBy => apiModel.redeemedBy?.toString();
}

// ------------------------ Backpack Gashapon Reward Model ------------------------

/// Backpack gashapon reward model that composes the swagger `UserGashaponRewardPublicView` and
/// adds a few convenience fields (e.g., computed image URL).
@freezed
abstract class BackpackGashaponRewardModel with _$BackpackGashaponRewardModel {
  const factory BackpackGashaponRewardModel({
    required UserGashaponRewardPublicView apiModel,
    required String imageUrl,
  }) = _BackpackGashaponRewardModel;

  factory BackpackGashaponRewardModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackGashaponRewardModelFromJson(json);

  /// Factory to create from API model and compute image URL
  factory BackpackGashaponRewardModel.fromApiModel(
      UserGashaponRewardPublicView apiModel) {
    final gashaponItemId = apiModel.gashaponReward.gashaponItem.id;
    return BackpackGashaponRewardModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getGashaponItemImageUrl(gashaponItemId),
    );
  }
}

/// Convenience accessors for UI and filtering
extension BackpackGashaponRewardModelExtension on BackpackGashaponRewardModel {
  // Underlying API model
  UserGashaponRewardPublicView get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;
  String get gashaponId => apiModel.gashaponReward.gashaponItem.id;

  // Localized fields from snapshot
  String get itemName =>
      apiModel.gashaponReward.gashaponItem.name.getLocalizedName();
  String get itemDescription =>
      apiModel.gashaponReward.gashaponItem.description.getLocalizedName();

  // Point and carbon point
  int get point => apiModel.gashaponMachine.point;
  double get carbonPoint => apiModel.gashaponMachine.carbonPoint;

  // Dates
  DateTime get purchaseDate => apiModel.createdDate.toLocal();
  DateTime? get redeemedDate {
    final value = apiModel.redeemedDate;
    if (value == null) return null;
    if (value is DateTime) return value.toLocal();
    if (value is String) {
      return DateTime.tryParse(value)?.toLocal();
    }
    return null;
  }

  DateTime? get redeemCodeExpiredDate {
    final value = apiModel.redeemCodeExpiredDate;
    if (value == null) return null;
    if (value is DateTime) return value.toLocal();
    if (value is String) {
      return DateTime.tryParse(value)?.toLocal();
    }
    return null;
  }

  // Redeem information
  RedeemInfo get redeemInfo => RedeemInfo.fromJson(
        apiModel.gashaponReward.gashaponItem.redeemInfo as Map<String, dynamic>,
      );
  // Self Redeem code
  String? get redeemCode => apiModel.redeemCode as String?;

  // Shipping infomation
  ShippingInfo get shippingInfo => ShippingInfo.fromJson(
        apiModel.shippingInfo as Map<String, dynamic>,
      );

  // Status
  bool get isRedeemable =>
      apiModel.gashaponReward.gashaponItem.redeemInfo != null;
  bool get isRedeemed => apiModel.redeemed;
  bool get isShippable =>
      apiModel.gashaponReward.gashaponItem.deliveryMethod ==
      GashaponItemPublicViewDeliveryMethod.shipping;
  String get redeemMethod {
    if (isRedeemable) {
      if (redeemInfo.method == RedeemInfoMethod.selfRedeem) {
        return 'Redeem by yourself';
      } else {
        return 'Redeem by staff';
      }
    } else if (isShippable) {
      return 'Shippable Items';
    } else {
      return 'Unredeemable';
    }
  }

  bool get isRedeemByYourself => redeemMethod == 'Redeem by yourself';

  bool get isShippingRequested => apiModel.shippingInfo != null;
  String get shippingStatus {
    if (apiModel.shippingInfo == null) {
      return 'Waiting for request to ship';
    } else if (shippingInfo.status == ShippingInfoStatus.shipped) {
      return 'Shipping In Progress';
    } else if (shippingInfo.status == ShippingInfoStatus.received) {
      return 'Shipping Completed';
    } else {
      return 'Shipping Requested';
    }
  }

  // Redeem location
  Location? get redeemLocation {
    if (isRedeemable) {
      final locationJson = Location.fromJson(
        redeemInfo.location as Map<String, dynamic>,
      );
      return locationJson;
    }
    return null;
  }

  double? get redeemLocationLatitude => redeemLocation?.latitude as double?;
  double? get redeemLocationLongitude => redeemLocation?.longitude as double?;
  String? get redeemLocationAddress => redeemLocation?.address as String?;
  double? get redeemLocationRadius => redeemLocation?.radius as double?;
  String? get redeemLocationUrl => redeemLocation?.locationUrl as String?;

  // Tracking Number
  String? get trackingNumber => apiModel.shippingInfo != null
      ? shippingInfo.trackingNumber as String?
      : null;

  // Display gashapon machine name; fallback to id when actual name not available in payload
  String get gashaponMachineNameDisplay =>
      apiModel.gashaponMachine.name.getLocalizedName();
}

// ------------------------ Request To Scan Response Model ------------------------

/// Response model from request to qr code scan
@freezed
abstract class RequestToScanResponseModel with _$RequestToScanResponseModel {
  const factory RequestToScanResponseModel({
    @JsonKey(
      fromJson: _redeemWithScanFromJson,
      toJson: _redeemWithScanToJson,
    )
    required RedeemWithScan apiModel,
  }) = _RequestToScanResponseModel;

  factory RequestToScanResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RequestToScanResponseModelFromJson(json);

  /// Factory to create from API model
  factory RequestToScanResponseModel.fromApiModel(RedeemWithScan apiModel) {
    return RequestToScanResponseModel(
      apiModel: apiModel,
    );
  }
}

// Custom converters for RedeemWithScan
RedeemWithScan _redeemWithScanFromJson(Map<String, dynamic> json) =>
    RedeemWithScan.fromJson(json);

Map<String, dynamic> _redeemWithScanToJson(RedeemWithScan apiModel) =>
    apiModel.toJson();
