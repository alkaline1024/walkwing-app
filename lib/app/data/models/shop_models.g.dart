// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShopModel _$ShopModelFromJson(Map<String, dynamic> json) => _ShopModel(
      apiModel:
          ShopPublicView.fromJson(json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$ShopModelToJson(_ShopModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_ShopItemModel _$ShopItemModelFromJson(Map<String, dynamic> json) =>
    _ShopItemModel(
      apiModel:
          ShopItemPublicView.fromJson(json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
      shopId: json['shopId'] as String,
      shopName: json['shopName'] as Object,
    );

Map<String, dynamic> _$ShopItemModelToJson(_ShopItemModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
      'shopId': instance.shopId,
      'shopName': instance.shopName,
    };
