// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackpackShopItemModel _$BackpackShopItemModelFromJson(
        Map<String, dynamic> json) =>
    _BackpackShopItemModel(
      apiModel: UserShopItemPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$BackpackShopItemModelToJson(
        _BackpackShopItemModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_RequestToScanShopItemResponseModel
    _$RequestToScanShopItemResponseModelFromJson(Map<String, dynamic> json) =>
        _RequestToScanShopItemResponseModel(
          apiModel:
              ScanRequest.fromJson(json['apiModel'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$RequestToScanShopItemResponseModelToJson(
        _RequestToScanShopItemResponseModel instance) =>
    <String, dynamic>{
      'apiModel': _redeemWithScanToJson(instance.apiModel),
    };
