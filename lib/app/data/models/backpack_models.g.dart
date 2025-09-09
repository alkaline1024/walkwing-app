// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackpackItemModel _$BackpackItemModelFromJson(Map<String, dynamic> json) =>
    _BackpackItemModel(
      apiModel: UserShopItem.fromJson(json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$BackpackItemModelToJson(_BackpackItemModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };
