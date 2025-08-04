// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shop_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShopReference {
  String get attr;

  /// Create a copy of ShopReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShopReferenceCopyWith<ShopReference> get copyWith =>
      _$ShopReferenceCopyWithImpl<ShopReference>(
          this as ShopReference, _$identity);

  /// Serializes this ShopReference to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShopReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'ShopReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class $ShopReferenceCopyWith<$Res> {
  factory $ShopReferenceCopyWith(
          ShopReference value, $Res Function(ShopReference) _then) =
      _$ShopReferenceCopyWithImpl;
  @useResult
  $Res call({String attr});
}

/// @nodoc
class _$ShopReferenceCopyWithImpl<$Res>
    implements $ShopReferenceCopyWith<$Res> {
  _$ShopReferenceCopyWithImpl(this._self, this._then);

  final ShopReference _self;
  final $Res Function(ShopReference) _then;

  /// Create a copy of ShopReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attr = null,
  }) {
    return _then(_self.copyWith(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopReference implements ShopReference {
  const _ShopReference({required this.attr});
  factory _ShopReference.fromJson(Map<String, dynamic> json) =>
      _$ShopReferenceFromJson(json);

  @override
  final String attr;

  /// Create a copy of ShopReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShopReferenceCopyWith<_ShopReference> get copyWith =>
      __$ShopReferenceCopyWithImpl<_ShopReference>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShopReferenceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShopReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'ShopReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class _$ShopReferenceCopyWith<$Res>
    implements $ShopReferenceCopyWith<$Res> {
  factory _$ShopReferenceCopyWith(
          _ShopReference value, $Res Function(_ShopReference) _then) =
      __$ShopReferenceCopyWithImpl;
  @override
  @useResult
  $Res call({String attr});
}

/// @nodoc
class __$ShopReferenceCopyWithImpl<$Res>
    implements _$ShopReferenceCopyWith<$Res> {
  __$ShopReferenceCopyWithImpl(this._self, this._then);

  final _ShopReference _self;
  final $Res Function(_ShopReference) _then;

  /// Create a copy of ShopReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attr = null,
  }) {
    return _then(_ShopReference(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$CreatedByReference {
  String get attr;

  /// Create a copy of CreatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreatedByReferenceCopyWith<CreatedByReference> get copyWith =>
      _$CreatedByReferenceCopyWithImpl<CreatedByReference>(
          this as CreatedByReference, _$identity);

  /// Serializes this CreatedByReference to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatedByReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'CreatedByReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class $CreatedByReferenceCopyWith<$Res> {
  factory $CreatedByReferenceCopyWith(
          CreatedByReference value, $Res Function(CreatedByReference) _then) =
      _$CreatedByReferenceCopyWithImpl;
  @useResult
  $Res call({String attr});
}

/// @nodoc
class _$CreatedByReferenceCopyWithImpl<$Res>
    implements $CreatedByReferenceCopyWith<$Res> {
  _$CreatedByReferenceCopyWithImpl(this._self, this._then);

  final CreatedByReference _self;
  final $Res Function(CreatedByReference) _then;

  /// Create a copy of CreatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attr = null,
  }) {
    return _then(_self.copyWith(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CreatedByReference implements CreatedByReference {
  const _CreatedByReference({required this.attr});
  factory _CreatedByReference.fromJson(Map<String, dynamic> json) =>
      _$CreatedByReferenceFromJson(json);

  @override
  final String attr;

  /// Create a copy of CreatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreatedByReferenceCopyWith<_CreatedByReference> get copyWith =>
      __$CreatedByReferenceCopyWithImpl<_CreatedByReference>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CreatedByReferenceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreatedByReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'CreatedByReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class _$CreatedByReferenceCopyWith<$Res>
    implements $CreatedByReferenceCopyWith<$Res> {
  factory _$CreatedByReferenceCopyWith(
          _CreatedByReference value, $Res Function(_CreatedByReference) _then) =
      __$CreatedByReferenceCopyWithImpl;
  @override
  @useResult
  $Res call({String attr});
}

/// @nodoc
class __$CreatedByReferenceCopyWithImpl<$Res>
    implements _$CreatedByReferenceCopyWith<$Res> {
  __$CreatedByReferenceCopyWithImpl(this._self, this._then);

  final _CreatedByReference _self;
  final $Res Function(_CreatedByReference) _then;

  /// Create a copy of CreatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attr = null,
  }) {
    return _then(_CreatedByReference(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$UpdatedByReference {
  String get attr;

  /// Create a copy of UpdatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatedByReferenceCopyWith<UpdatedByReference> get copyWith =>
      _$UpdatedByReferenceCopyWithImpl<UpdatedByReference>(
          this as UpdatedByReference, _$identity);

  /// Serializes this UpdatedByReference to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatedByReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'UpdatedByReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class $UpdatedByReferenceCopyWith<$Res> {
  factory $UpdatedByReferenceCopyWith(
          UpdatedByReference value, $Res Function(UpdatedByReference) _then) =
      _$UpdatedByReferenceCopyWithImpl;
  @useResult
  $Res call({String attr});
}

/// @nodoc
class _$UpdatedByReferenceCopyWithImpl<$Res>
    implements $UpdatedByReferenceCopyWith<$Res> {
  _$UpdatedByReferenceCopyWithImpl(this._self, this._then);

  final UpdatedByReference _self;
  final $Res Function(UpdatedByReference) _then;

  /// Create a copy of UpdatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attr = null,
  }) {
    return _then(_self.copyWith(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _UpdatedByReference implements UpdatedByReference {
  const _UpdatedByReference({required this.attr});
  factory _UpdatedByReference.fromJson(Map<String, dynamic> json) =>
      _$UpdatedByReferenceFromJson(json);

  @override
  final String attr;

  /// Create a copy of UpdatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdatedByReferenceCopyWith<_UpdatedByReference> get copyWith =>
      __$UpdatedByReferenceCopyWithImpl<_UpdatedByReference>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UpdatedByReferenceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdatedByReference &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'UpdatedByReference(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class _$UpdatedByReferenceCopyWith<$Res>
    implements $UpdatedByReferenceCopyWith<$Res> {
  factory _$UpdatedByReferenceCopyWith(
          _UpdatedByReference value, $Res Function(_UpdatedByReference) _then) =
      __$UpdatedByReferenceCopyWithImpl;
  @override
  @useResult
  $Res call({String attr});
}

/// @nodoc
class __$UpdatedByReferenceCopyWithImpl<$Res>
    implements _$UpdatedByReferenceCopyWith<$Res> {
  __$UpdatedByReferenceCopyWithImpl(this._self, this._then);

  final _UpdatedByReference _self;
  final $Res Function(_UpdatedByReference) _then;

  /// Create a copy of UpdatedByReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attr = null,
  }) {
    return _then(_UpdatedByReference(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$CleanedShopItemData {
  String get id;
  Object get name;
  Object get description;
  int get price;
  int get stockAmount;
  int get purchaseLimit;
  String get status;
  String get imageUrl;
  ShopReference get shop;
  CreatedByReference get createdBy;
  UpdatedByReference get updatedBy;
  DateTime get createdDate;
  DateTime get updatedDate;

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CleanedShopItemDataCopyWith<CleanedShopItemData> get copyWith =>
      _$CleanedShopItemDataCopyWithImpl<CleanedShopItemData>(
          this as CleanedShopItemData, _$identity);

  /// Serializes this CleanedShopItemData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CleanedShopItemData &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.stockAmount, stockAmount) ||
                other.stockAmount == stockAmount) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shop, shop) || other.shop == shop) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      price,
      stockAmount,
      purchaseLimit,
      status,
      imageUrl,
      shop,
      createdBy,
      updatedBy,
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'CleanedShopItemData(id: $id, name: $name, description: $description, price: $price, stockAmount: $stockAmount, purchaseLimit: $purchaseLimit, status: $status, imageUrl: $imageUrl, shop: $shop, createdBy: $createdBy, updatedBy: $updatedBy, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class $CleanedShopItemDataCopyWith<$Res> {
  factory $CleanedShopItemDataCopyWith(
          CleanedShopItemData value, $Res Function(CleanedShopItemData) _then) =
      _$CleanedShopItemDataCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      int price,
      int stockAmount,
      int purchaseLimit,
      String status,
      String imageUrl,
      ShopReference shop,
      CreatedByReference createdBy,
      UpdatedByReference updatedBy,
      DateTime createdDate,
      DateTime updatedDate});

  $ShopReferenceCopyWith<$Res> get shop;
  $CreatedByReferenceCopyWith<$Res> get createdBy;
  $UpdatedByReferenceCopyWith<$Res> get updatedBy;
}

/// @nodoc
class _$CleanedShopItemDataCopyWithImpl<$Res>
    implements $CleanedShopItemDataCopyWith<$Res> {
  _$CleanedShopItemDataCopyWithImpl(this._self, this._then);

  final CleanedShopItemData _self;
  final $Res Function(CleanedShopItemData) _then;

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? price = null,
    Object? stockAmount = null,
    Object? purchaseLimit = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? shop = null,
    Object? createdBy = null,
    Object? updatedBy = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      stockAmount: null == stockAmount
          ? _self.stockAmount
          : stockAmount // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseLimit: null == purchaseLimit
          ? _self.purchaseLimit
          : purchaseLimit // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shop: null == shop
          ? _self.shop
          : shop // ignore: cast_nullable_to_non_nullable
              as ShopReference,
      createdBy: null == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as CreatedByReference,
      updatedBy: null == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as UpdatedByReference,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShopReferenceCopyWith<$Res> get shop {
    return $ShopReferenceCopyWith<$Res>(_self.shop, (value) {
      return _then(_self.copyWith(shop: value));
    });
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreatedByReferenceCopyWith<$Res> get createdBy {
    return $CreatedByReferenceCopyWith<$Res>(_self.createdBy, (value) {
      return _then(_self.copyWith(createdBy: value));
    });
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdatedByReferenceCopyWith<$Res> get updatedBy {
    return $UpdatedByReferenceCopyWith<$Res>(_self.updatedBy, (value) {
      return _then(_self.copyWith(updatedBy: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _CleanedShopItemData implements CleanedShopItemData {
  const _CleanedShopItemData(
      {required this.id,
      required this.name,
      required this.description,
      required this.price,
      required this.stockAmount,
      required this.purchaseLimit,
      required this.status,
      required this.imageUrl,
      required this.shop,
      required this.createdBy,
      required this.updatedBy,
      required this.createdDate,
      required this.updatedDate});
  factory _CleanedShopItemData.fromJson(Map<String, dynamic> json) =>
      _$CleanedShopItemDataFromJson(json);

  @override
  final String id;
  @override
  final Object name;
  @override
  final Object description;
  @override
  final int price;
  @override
  final int stockAmount;
  @override
  final int purchaseLimit;
  @override
  final String status;
  @override
  final String imageUrl;
  @override
  final ShopReference shop;
  @override
  final CreatedByReference createdBy;
  @override
  final UpdatedByReference updatedBy;
  @override
  final DateTime createdDate;
  @override
  final DateTime updatedDate;

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CleanedShopItemDataCopyWith<_CleanedShopItemData> get copyWith =>
      __$CleanedShopItemDataCopyWithImpl<_CleanedShopItemData>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CleanedShopItemDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CleanedShopItemData &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.stockAmount, stockAmount) ||
                other.stockAmount == stockAmount) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shop, shop) || other.shop == shop) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      price,
      stockAmount,
      purchaseLimit,
      status,
      imageUrl,
      shop,
      createdBy,
      updatedBy,
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'CleanedShopItemData(id: $id, name: $name, description: $description, price: $price, stockAmount: $stockAmount, purchaseLimit: $purchaseLimit, status: $status, imageUrl: $imageUrl, shop: $shop, createdBy: $createdBy, updatedBy: $updatedBy, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class _$CleanedShopItemDataCopyWith<$Res>
    implements $CleanedShopItemDataCopyWith<$Res> {
  factory _$CleanedShopItemDataCopyWith(_CleanedShopItemData value,
          $Res Function(_CleanedShopItemData) _then) =
      __$CleanedShopItemDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      int price,
      int stockAmount,
      int purchaseLimit,
      String status,
      String imageUrl,
      ShopReference shop,
      CreatedByReference createdBy,
      UpdatedByReference updatedBy,
      DateTime createdDate,
      DateTime updatedDate});

  @override
  $ShopReferenceCopyWith<$Res> get shop;
  @override
  $CreatedByReferenceCopyWith<$Res> get createdBy;
  @override
  $UpdatedByReferenceCopyWith<$Res> get updatedBy;
}

/// @nodoc
class __$CleanedShopItemDataCopyWithImpl<$Res>
    implements _$CleanedShopItemDataCopyWith<$Res> {
  __$CleanedShopItemDataCopyWithImpl(this._self, this._then);

  final _CleanedShopItemData _self;
  final $Res Function(_CleanedShopItemData) _then;

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? price = null,
    Object? stockAmount = null,
    Object? purchaseLimit = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? shop = null,
    Object? createdBy = null,
    Object? updatedBy = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_CleanedShopItemData(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      stockAmount: null == stockAmount
          ? _self.stockAmount
          : stockAmount // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseLimit: null == purchaseLimit
          ? _self.purchaseLimit
          : purchaseLimit // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shop: null == shop
          ? _self.shop
          : shop // ignore: cast_nullable_to_non_nullable
              as ShopReference,
      createdBy: null == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as CreatedByReference,
      updatedBy: null == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as UpdatedByReference,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShopReferenceCopyWith<$Res> get shop {
    return $ShopReferenceCopyWith<$Res>(_self.shop, (value) {
      return _then(_self.copyWith(shop: value));
    });
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreatedByReferenceCopyWith<$Res> get createdBy {
    return $CreatedByReferenceCopyWith<$Res>(_self.createdBy, (value) {
      return _then(_self.copyWith(createdBy: value));
    });
  }

  /// Create a copy of CleanedShopItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdatedByReferenceCopyWith<$Res> get updatedBy {
    return $UpdatedByReferenceCopyWith<$Res>(_self.updatedBy, (value) {
      return _then(_self.copyWith(updatedBy: value));
    });
  }
}

/// @nodoc
mixin _$ShopModel {
  String get id;
  Object get name;
  Object get description;
  List<String> get categories;
  String get status;
  String get imageUrl;
  DateTime get createdDate;
  DateTime get updatedDate;

  /// Create a copy of ShopModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShopModelCopyWith<ShopModel> get copyWith =>
      _$ShopModelCopyWithImpl<ShopModel>(this as ShopModel, _$identity);

  /// Serializes this ShopModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShopModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      const DeepCollectionEquality().hash(categories),
      status,
      imageUrl,
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'ShopModel(id: $id, name: $name, description: $description, categories: $categories, status: $status, imageUrl: $imageUrl, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class $ShopModelCopyWith<$Res> {
  factory $ShopModelCopyWith(ShopModel value, $Res Function(ShopModel) _then) =
      _$ShopModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      List<String> categories,
      String status,
      String imageUrl,
      DateTime createdDate,
      DateTime updatedDate});
}

/// @nodoc
class _$ShopModelCopyWithImpl<$Res> implements $ShopModelCopyWith<$Res> {
  _$ShopModelCopyWithImpl(this._self, this._then);

  final ShopModel _self;
  final $Res Function(ShopModel) _then;

  /// Create a copy of ShopModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? categories = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      categories: null == categories
          ? _self.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopModel implements ShopModel {
  const _ShopModel(
      {required this.id,
      required this.name,
      required this.description,
      required final List<String> categories,
      required this.status,
      required this.imageUrl,
      required this.createdDate,
      required this.updatedDate})
      : _categories = categories;
  factory _ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  @override
  final String id;
  @override
  final Object name;
  @override
  final Object description;
  final List<String> _categories;
  @override
  List<String> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  final String status;
  @override
  final String imageUrl;
  @override
  final DateTime createdDate;
  @override
  final DateTime updatedDate;

  /// Create a copy of ShopModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShopModelCopyWith<_ShopModel> get copyWith =>
      __$ShopModelCopyWithImpl<_ShopModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShopModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShopModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      const DeepCollectionEquality().hash(_categories),
      status,
      imageUrl,
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'ShopModel(id: $id, name: $name, description: $description, categories: $categories, status: $status, imageUrl: $imageUrl, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class _$ShopModelCopyWith<$Res>
    implements $ShopModelCopyWith<$Res> {
  factory _$ShopModelCopyWith(
          _ShopModel value, $Res Function(_ShopModel) _then) =
      __$ShopModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      List<String> categories,
      String status,
      String imageUrl,
      DateTime createdDate,
      DateTime updatedDate});
}

/// @nodoc
class __$ShopModelCopyWithImpl<$Res> implements _$ShopModelCopyWith<$Res> {
  __$ShopModelCopyWithImpl(this._self, this._then);

  final _ShopModel _self;
  final $Res Function(_ShopModel) _then;

  /// Create a copy of ShopModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? categories = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_ShopModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$ShopItemModel {
  String get id;
  Object get name;
  Object get description;
  int get price;
  double get carbonPrice;
  int get stockAmount;
  int get purchaseLimit;
  String get status;
  String get imageUrl;
  String get shopId;
  Object get shopName;
  DateTime get createdDate;
  DateTime get updatedDate;

  /// Create a copy of ShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShopItemModelCopyWith<ShopItemModel> get copyWith =>
      _$ShopItemModelCopyWithImpl<ShopItemModel>(
          this as ShopItemModel, _$identity);

  /// Serializes this ShopItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShopItemModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.carbonPrice, carbonPrice) ||
                other.carbonPrice == carbonPrice) &&
            (identical(other.stockAmount, stockAmount) ||
                other.stockAmount == stockAmount) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shopId, shopId) || other.shopId == shopId) &&
            const DeepCollectionEquality().equals(other.shopName, shopName) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      price,
      carbonPrice,
      stockAmount,
      purchaseLimit,
      status,
      imageUrl,
      shopId,
      const DeepCollectionEquality().hash(shopName),
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'ShopItemModel(id: $id, name: $name, description: $description, price: $price, carbonPrice: $carbonPrice, stockAmount: $stockAmount, purchaseLimit: $purchaseLimit, status: $status, imageUrl: $imageUrl, shopId: $shopId, shopName: $shopName, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class $ShopItemModelCopyWith<$Res> {
  factory $ShopItemModelCopyWith(
          ShopItemModel value, $Res Function(ShopItemModel) _then) =
      _$ShopItemModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      int price,
      double carbonPrice,
      int stockAmount,
      int purchaseLimit,
      String status,
      String imageUrl,
      String shopId,
      Object shopName,
      DateTime createdDate,
      DateTime updatedDate});
}

/// @nodoc
class _$ShopItemModelCopyWithImpl<$Res>
    implements $ShopItemModelCopyWith<$Res> {
  _$ShopItemModelCopyWithImpl(this._self, this._then);

  final ShopItemModel _self;
  final $Res Function(ShopItemModel) _then;

  /// Create a copy of ShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? price = null,
    Object? carbonPrice = null,
    Object? stockAmount = null,
    Object? purchaseLimit = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? shopId = null,
    Object? shopName = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      carbonPrice: null == carbonPrice
          ? _self.carbonPrice
          : carbonPrice // ignore: cast_nullable_to_non_nullable
              as double,
      stockAmount: null == stockAmount
          ? _self.stockAmount
          : stockAmount // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseLimit: null == purchaseLimit
          ? _self.purchaseLimit
          : purchaseLimit // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shopId: null == shopId
          ? _self.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String,
      shopName: null == shopName ? _self.shopName : shopName,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopItemModel implements ShopItemModel {
  const _ShopItemModel(
      {required this.id,
      required this.name,
      required this.description,
      required this.price,
      required this.carbonPrice,
      required this.stockAmount,
      required this.purchaseLimit,
      required this.status,
      required this.imageUrl,
      required this.shopId,
      required this.shopName,
      required this.createdDate,
      required this.updatedDate});
  factory _ShopItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShopItemModelFromJson(json);

  @override
  final String id;
  @override
  final Object name;
  @override
  final Object description;
  @override
  final int price;
  @override
  final double carbonPrice;
  @override
  final int stockAmount;
  @override
  final int purchaseLimit;
  @override
  final String status;
  @override
  final String imageUrl;
  @override
  final String shopId;
  @override
  final Object shopName;
  @override
  final DateTime createdDate;
  @override
  final DateTime updatedDate;

  /// Create a copy of ShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShopItemModelCopyWith<_ShopItemModel> get copyWith =>
      __$ShopItemModelCopyWithImpl<_ShopItemModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShopItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShopItemModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.carbonPrice, carbonPrice) ||
                other.carbonPrice == carbonPrice) &&
            (identical(other.stockAmount, stockAmount) ||
                other.stockAmount == stockAmount) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shopId, shopId) || other.shopId == shopId) &&
            const DeepCollectionEquality().equals(other.shopName, shopName) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(name),
      const DeepCollectionEquality().hash(description),
      price,
      carbonPrice,
      stockAmount,
      purchaseLimit,
      status,
      imageUrl,
      shopId,
      const DeepCollectionEquality().hash(shopName),
      createdDate,
      updatedDate);

  @override
  String toString() {
    return 'ShopItemModel(id: $id, name: $name, description: $description, price: $price, carbonPrice: $carbonPrice, stockAmount: $stockAmount, purchaseLimit: $purchaseLimit, status: $status, imageUrl: $imageUrl, shopId: $shopId, shopName: $shopName, createdDate: $createdDate, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class _$ShopItemModelCopyWith<$Res>
    implements $ShopItemModelCopyWith<$Res> {
  factory _$ShopItemModelCopyWith(
          _ShopItemModel value, $Res Function(_ShopItemModel) _then) =
      __$ShopItemModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      Object name,
      Object description,
      int price,
      double carbonPrice,
      int stockAmount,
      int purchaseLimit,
      String status,
      String imageUrl,
      String shopId,
      Object shopName,
      DateTime createdDate,
      DateTime updatedDate});
}

/// @nodoc
class __$ShopItemModelCopyWithImpl<$Res>
    implements _$ShopItemModelCopyWith<$Res> {
  __$ShopItemModelCopyWithImpl(this._self, this._then);

  final _ShopItemModel _self;
  final $Res Function(_ShopItemModel) _then;

  /// Create a copy of ShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? price = null,
    Object? carbonPrice = null,
    Object? stockAmount = null,
    Object? purchaseLimit = null,
    Object? status = null,
    Object? imageUrl = null,
    Object? shopId = null,
    Object? shopName = null,
    Object? createdDate = null,
    Object? updatedDate = null,
  }) {
    return _then(_ShopItemModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      description: null == description ? _self.description : description,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      carbonPrice: null == carbonPrice
          ? _self.carbonPrice
          : carbonPrice // ignore: cast_nullable_to_non_nullable
              as double,
      stockAmount: null == stockAmount
          ? _self.stockAmount
          : stockAmount // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseLimit: null == purchaseLimit
          ? _self.purchaseLimit
          : purchaseLimit // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shopId: null == shopId
          ? _self.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String,
      shopName: null == shopName ? _self.shopName : shopName,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$ShopCategoryModel {
  String get id;
  Object get name;
  String get icon;

  /// Create a copy of ShopCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShopCategoryModelCopyWith<ShopCategoryModel> get copyWith =>
      _$ShopCategoryModelCopyWithImpl<ShopCategoryModel>(
          this as ShopCategoryModel, _$identity);

  /// Serializes this ShopCategoryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShopCategoryModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, const DeepCollectionEquality().hash(name), icon);

  @override
  String toString() {
    return 'ShopCategoryModel(id: $id, name: $name, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class $ShopCategoryModelCopyWith<$Res> {
  factory $ShopCategoryModelCopyWith(
          ShopCategoryModel value, $Res Function(ShopCategoryModel) _then) =
      _$ShopCategoryModelCopyWithImpl;
  @useResult
  $Res call({String id, Object name, String icon});
}

/// @nodoc
class _$ShopCategoryModelCopyWithImpl<$Res>
    implements $ShopCategoryModelCopyWith<$Res> {
  _$ShopCategoryModelCopyWithImpl(this._self, this._then);

  final ShopCategoryModel _self;
  final $Res Function(ShopCategoryModel) _then;

  /// Create a copy of ShopCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? icon = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopCategoryModel implements ShopCategoryModel {
  const _ShopCategoryModel(
      {required this.id, required this.name, required this.icon});
  factory _ShopCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ShopCategoryModelFromJson(json);

  @override
  final String id;
  @override
  final Object name;
  @override
  final String icon;

  /// Create a copy of ShopCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShopCategoryModelCopyWith<_ShopCategoryModel> get copyWith =>
      __$ShopCategoryModelCopyWithImpl<_ShopCategoryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShopCategoryModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShopCategoryModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.name, name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, const DeepCollectionEquality().hash(name), icon);

  @override
  String toString() {
    return 'ShopCategoryModel(id: $id, name: $name, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class _$ShopCategoryModelCopyWith<$Res>
    implements $ShopCategoryModelCopyWith<$Res> {
  factory _$ShopCategoryModelCopyWith(
          _ShopCategoryModel value, $Res Function(_ShopCategoryModel) _then) =
      __$ShopCategoryModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, Object name, String icon});
}

/// @nodoc
class __$ShopCategoryModelCopyWithImpl<$Res>
    implements _$ShopCategoryModelCopyWith<$Res> {
  __$ShopCategoryModelCopyWithImpl(this._self, this._then);

  final _ShopCategoryModel _self;
  final $Res Function(_ShopCategoryModel) _then;

  /// Create a copy of ShopCategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? icon = null,
  }) {
    return _then(_ShopCategoryModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name ? _self.name : name,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ShopState {
  List<ShopModel> get shops;
  List<ShopItemModel> get items;
  List<ShopCategoryModel> get categories;
  int get selectedCategoryIndex;
  String get searchQuery;
  bool get isLoading;
  String? get error;

  /// Create a copy of ShopState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShopStateCopyWith<ShopState> get copyWith =>
      _$ShopStateCopyWithImpl<ShopState>(this as ShopState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShopState &&
            const DeepCollectionEquality().equals(other.shops, shops) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            (identical(other.selectedCategoryIndex, selectedCategoryIndex) ||
                other.selectedCategoryIndex == selectedCategoryIndex) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(shops),
      const DeepCollectionEquality().hash(items),
      const DeepCollectionEquality().hash(categories),
      selectedCategoryIndex,
      searchQuery,
      isLoading,
      error);

  @override
  String toString() {
    return 'ShopState(shops: $shops, items: $items, categories: $categories, selectedCategoryIndex: $selectedCategoryIndex, searchQuery: $searchQuery, isLoading: $isLoading, error: $error)';
  }
}

/// @nodoc
abstract mixin class $ShopStateCopyWith<$Res> {
  factory $ShopStateCopyWith(ShopState value, $Res Function(ShopState) _then) =
      _$ShopStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ShopModel> shops,
      List<ShopItemModel> items,
      List<ShopCategoryModel> categories,
      int selectedCategoryIndex,
      String searchQuery,
      bool isLoading,
      String? error});
}

/// @nodoc
class _$ShopStateCopyWithImpl<$Res> implements $ShopStateCopyWith<$Res> {
  _$ShopStateCopyWithImpl(this._self, this._then);

  final ShopState _self;
  final $Res Function(ShopState) _then;

  /// Create a copy of ShopState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shops = null,
    Object? items = null,
    Object? categories = null,
    Object? selectedCategoryIndex = null,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      shops: null == shops
          ? _self.shops
          : shops // ignore: cast_nullable_to_non_nullable
              as List<ShopModel>,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ShopItemModel>,
      categories: null == categories
          ? _self.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<ShopCategoryModel>,
      selectedCategoryIndex: null == selectedCategoryIndex
          ? _self.selectedCategoryIndex
          : selectedCategoryIndex // ignore: cast_nullable_to_non_nullable
              as int,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _ShopState implements ShopState {
  const _ShopState(
      {final List<ShopModel> shops = const [],
      final List<ShopItemModel> items = const [],
      final List<ShopCategoryModel> categories = const [],
      this.selectedCategoryIndex = 0,
      this.searchQuery = '',
      this.isLoading = false,
      this.error = null})
      : _shops = shops,
        _items = items,
        _categories = categories;

  final List<ShopModel> _shops;
  @override
  @JsonKey()
  List<ShopModel> get shops {
    if (_shops is EqualUnmodifiableListView) return _shops;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shops);
  }

  final List<ShopItemModel> _items;
  @override
  @JsonKey()
  List<ShopItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<ShopCategoryModel> _categories;
  @override
  @JsonKey()
  List<ShopCategoryModel> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey()
  final int selectedCategoryIndex;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final String? error;

  /// Create a copy of ShopState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShopStateCopyWith<_ShopState> get copyWith =>
      __$ShopStateCopyWithImpl<_ShopState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShopState &&
            const DeepCollectionEquality().equals(other._shops, _shops) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.selectedCategoryIndex, selectedCategoryIndex) ||
                other.selectedCategoryIndex == selectedCategoryIndex) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_shops),
      const DeepCollectionEquality().hash(_items),
      const DeepCollectionEquality().hash(_categories),
      selectedCategoryIndex,
      searchQuery,
      isLoading,
      error);

  @override
  String toString() {
    return 'ShopState(shops: $shops, items: $items, categories: $categories, selectedCategoryIndex: $selectedCategoryIndex, searchQuery: $searchQuery, isLoading: $isLoading, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$ShopStateCopyWith<$Res>
    implements $ShopStateCopyWith<$Res> {
  factory _$ShopStateCopyWith(
          _ShopState value, $Res Function(_ShopState) _then) =
      __$ShopStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ShopModel> shops,
      List<ShopItemModel> items,
      List<ShopCategoryModel> categories,
      int selectedCategoryIndex,
      String searchQuery,
      bool isLoading,
      String? error});
}

/// @nodoc
class __$ShopStateCopyWithImpl<$Res> implements _$ShopStateCopyWith<$Res> {
  __$ShopStateCopyWithImpl(this._self, this._then);

  final _ShopState _self;
  final $Res Function(_ShopState) _then;

  /// Create a copy of ShopState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shops = null,
    Object? items = null,
    Object? categories = null,
    Object? selectedCategoryIndex = null,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_ShopState(
      shops: null == shops
          ? _self._shops
          : shops // ignore: cast_nullable_to_non_nullable
              as List<ShopModel>,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ShopItemModel>,
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<ShopCategoryModel>,
      selectedCategoryIndex: null == selectedCategoryIndex
          ? _self.selectedCategoryIndex
          : selectedCategoryIndex // ignore: cast_nullable_to_non_nullable
              as int,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
