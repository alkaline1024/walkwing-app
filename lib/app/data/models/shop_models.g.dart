// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShopReference _$ShopReferenceFromJson(Map<String, dynamic> json) =>
    _ShopReference(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopReferenceToJson(_ShopReference instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

_CreatedByReference _$CreatedByReferenceFromJson(Map<String, dynamic> json) =>
    _CreatedByReference(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$CreatedByReferenceToJson(_CreatedByReference instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

_UpdatedByReference _$UpdatedByReferenceFromJson(Map<String, dynamic> json) =>
    _UpdatedByReference(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UpdatedByReferenceToJson(_UpdatedByReference instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

_CleanedShopItemData _$CleanedShopItemDataFromJson(Map<String, dynamic> json) =>
    _CleanedShopItemData(
      id: json['id'] as String,
      name: json['name'] as Object,
      description: json['description'] as Object,
      price: (json['price'] as num).toInt(),
      stockAmount: (json['stockAmount'] as num).toInt(),
      purchaseLimit: (json['purchaseLimit'] as num).toInt(),
      status: json['status'] as String,
      imageUrl: json['imageUrl'] as String,
      shop: ShopReference.fromJson(json['shop'] as Map<String, dynamic>),
      createdBy: CreatedByReference.fromJson(
          json['createdBy'] as Map<String, dynamic>),
      updatedBy: UpdatedByReference.fromJson(
          json['updatedBy'] as Map<String, dynamic>),
      createdDate: DateTime.parse(json['createdDate'] as String),
      updatedDate: DateTime.parse(json['updatedDate'] as String),
    );

Map<String, dynamic> _$CleanedShopItemDataToJson(
        _CleanedShopItemData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'stockAmount': instance.stockAmount,
      'purchaseLimit': instance.purchaseLimit,
      'status': instance.status,
      'imageUrl': instance.imageUrl,
      'shop': instance.shop,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'createdDate': instance.createdDate.toIso8601String(),
      'updatedDate': instance.updatedDate.toIso8601String(),
    };

_ShopModel _$ShopModelFromJson(Map<String, dynamic> json) => _ShopModel(
      id: json['id'] as String,
      name: json['name'] as Object,
      description: json['description'] as Object,
      categories: (json['categories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      status: json['status'] as String,
      imageUrl: json['imageUrl'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      updatedDate: DateTime.parse(json['updatedDate'] as String),
    );

Map<String, dynamic> _$ShopModelToJson(_ShopModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'categories': instance.categories,
      'status': instance.status,
      'imageUrl': instance.imageUrl,
      'createdDate': instance.createdDate.toIso8601String(),
      'updatedDate': instance.updatedDate.toIso8601String(),
    };

_ShopItemModel _$ShopItemModelFromJson(Map<String, dynamic> json) =>
    _ShopItemModel(
      id: json['id'] as String,
      name: json['name'] as Object,
      description: json['description'] as Object,
      price: (json['price'] as num).toInt(),
      carbonPrice: (json['carbonPrice'] as num).toDouble(),
      stockAmount: (json['stockAmount'] as num).toInt(),
      purchaseLimit: (json['purchaseLimit'] as num).toInt(),
      status: json['status'] as String,
      imageUrl: json['imageUrl'] as String,
      shopId: json['shopId'] as String,
      shopName: json['shopName'] as Object,
      createdDate: DateTime.parse(json['createdDate'] as String),
      updatedDate: DateTime.parse(json['updatedDate'] as String),
    );

Map<String, dynamic> _$ShopItemModelToJson(_ShopItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'carbonPrice': instance.carbonPrice,
      'stockAmount': instance.stockAmount,
      'purchaseLimit': instance.purchaseLimit,
      'status': instance.status,
      'imageUrl': instance.imageUrl,
      'shopId': instance.shopId,
      'shopName': instance.shopName,
      'createdDate': instance.createdDate.toIso8601String(),
      'updatedDate': instance.updatedDate.toIso8601String(),
    };

_ShopCategoryModel _$ShopCategoryModelFromJson(Map<String, dynamic> json) =>
    _ShopCategoryModel(
      id: json['id'] as String,
      name: json['name'] as Object,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$ShopCategoryModelToJson(_ShopCategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
    };
