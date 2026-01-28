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
mixin _$ShopModel {
  ShopPublicView get apiModel;
  String get imageUrl;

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
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel, imageUrl);

  @override
  String toString() {
    return 'ShopModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $ShopModelCopyWith<$Res> {
  factory $ShopModelCopyWith(ShopModel value, $Res Function(ShopModel) _then) =
      _$ShopModelCopyWithImpl;
  @useResult
  $Res call({ShopPublicView apiModel, String imageUrl});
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
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_self.copyWith(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ShopPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopModel implements ShopModel {
  const _ShopModel({required this.apiModel, required this.imageUrl});
  factory _ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  @override
  final ShopPublicView apiModel;
  @override
  final String imageUrl;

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
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel, imageUrl);

  @override
  String toString() {
    return 'ShopModel(apiModel: $apiModel, imageUrl: $imageUrl)';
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
  $Res call({ShopPublicView apiModel, String imageUrl});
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
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_ShopModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ShopPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ShopItemModel {
  ShopItemPublicView get apiModel;
  String get imageUrl;
  String get shopId;
  String get shopName;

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
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shopId, shopId) || other.shopId == shopId) &&
            (identical(other.shopName, shopName) ||
                other.shopName == shopName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, apiModel, imageUrl, shopId, shopName);

  @override
  String toString() {
    return 'ShopItemModel(apiModel: $apiModel, imageUrl: $imageUrl, shopId: $shopId, shopName: $shopName)';
  }
}

/// @nodoc
abstract mixin class $ShopItemModelCopyWith<$Res> {
  factory $ShopItemModelCopyWith(
          ShopItemModel value, $Res Function(ShopItemModel) _then) =
      _$ShopItemModelCopyWithImpl;
  @useResult
  $Res call(
      {ShopItemPublicView apiModel,
      String imageUrl,
      String shopId,
      String shopName});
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
    Object? apiModel = null,
    Object? imageUrl = null,
    Object? shopId = null,
    Object? shopName = null,
  }) {
    return _then(_self.copyWith(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ShopItemPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shopId: null == shopId
          ? _self.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String,
      shopName: null == shopName
          ? _self.shopName
          : shopName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ShopItemModel implements ShopItemModel {
  const _ShopItemModel(
      {required this.apiModel,
      required this.imageUrl,
      required this.shopId,
      required this.shopName});
  factory _ShopItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShopItemModelFromJson(json);

  @override
  final ShopItemPublicView apiModel;
  @override
  final String imageUrl;
  @override
  final String shopId;
  @override
  final String shopName;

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
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.shopId, shopId) || other.shopId == shopId) &&
            (identical(other.shopName, shopName) ||
                other.shopName == shopName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, apiModel, imageUrl, shopId, shopName);

  @override
  String toString() {
    return 'ShopItemModel(apiModel: $apiModel, imageUrl: $imageUrl, shopId: $shopId, shopName: $shopName)';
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
      {ShopItemPublicView apiModel,
      String imageUrl,
      String shopId,
      String shopName});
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
    Object? apiModel = null,
    Object? imageUrl = null,
    Object? shopId = null,
    Object? shopName = null,
  }) {
    return _then(_ShopItemModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ShopItemPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      shopId: null == shopId
          ? _self.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String,
      shopName: null == shopName
          ? _self.shopName
          : shopName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
