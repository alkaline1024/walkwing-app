// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackpackItemModel _$BackpackItemModelFromJson(Map<String, dynamic> json) =>
    _BackpackItemModel(
      apiModel: UserShopItemPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$BackpackItemModelToJson(_BackpackItemModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_BackpackGashaponRewardModel _$BackpackGashaponRewardModelFromJson(
        Map<String, dynamic> json) =>
    _BackpackGashaponRewardModel(
      apiModel: UserGashaponRewardPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$BackpackGashaponRewardModelToJson(
        _BackpackGashaponRewardModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_RequestToScanResponseModel _$RequestToScanResponseModelFromJson(
        Map<String, dynamic> json) =>
    _RequestToScanResponseModel(
      apiModel:
          _redeemWithScanFromJson(json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RequestToScanResponseModelToJson(
        _RequestToScanResponseModel instance) =>
    <String, dynamic>{
      'apiModel': _redeemWithScanToJson(instance.apiModel),
    };
