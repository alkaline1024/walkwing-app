// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backpack_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackpackShopItemModel {
  UserShopItemPublicView get apiModel;
  String get imageUrl;

  /// Create a copy of BackpackShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BackpackShopItemModelCopyWith<BackpackShopItemModel> get copyWith =>
      _$BackpackShopItemModelCopyWithImpl<BackpackShopItemModel>(
          this as BackpackShopItemModel, _$identity);

  /// Serializes this BackpackShopItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BackpackShopItemModel &&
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
    return 'BackpackShopItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $BackpackShopItemModelCopyWith<$Res> {
  factory $BackpackShopItemModelCopyWith(BackpackShopItemModel value,
          $Res Function(BackpackShopItemModel) _then) =
      _$BackpackShopItemModelCopyWithImpl;
  @useResult
  $Res call({UserShopItemPublicView apiModel, String imageUrl});
}

/// @nodoc
class _$BackpackShopItemModelCopyWithImpl<$Res>
    implements $BackpackShopItemModelCopyWith<$Res> {
  _$BackpackShopItemModelCopyWithImpl(this._self, this._then);

  final BackpackShopItemModel _self;
  final $Res Function(BackpackShopItemModel) _then;

  /// Create a copy of BackpackShopItemModel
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
              as UserShopItemPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _BackpackShopItemModel implements BackpackShopItemModel {
  const _BackpackShopItemModel(
      {required this.apiModel, required this.imageUrl});
  factory _BackpackShopItemModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackShopItemModelFromJson(json);

  @override
  final UserShopItemPublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of BackpackShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BackpackShopItemModelCopyWith<_BackpackShopItemModel> get copyWith =>
      __$BackpackShopItemModelCopyWithImpl<_BackpackShopItemModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BackpackShopItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BackpackShopItemModel &&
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
    return 'BackpackShopItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$BackpackShopItemModelCopyWith<$Res>
    implements $BackpackShopItemModelCopyWith<$Res> {
  factory _$BackpackShopItemModelCopyWith(_BackpackShopItemModel value,
          $Res Function(_BackpackShopItemModel) _then) =
      __$BackpackShopItemModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserShopItemPublicView apiModel, String imageUrl});
}

/// @nodoc
class __$BackpackShopItemModelCopyWithImpl<$Res>
    implements _$BackpackShopItemModelCopyWith<$Res> {
  __$BackpackShopItemModelCopyWithImpl(this._self, this._then);

  final _BackpackShopItemModel _self;
  final $Res Function(_BackpackShopItemModel) _then;

  /// Create a copy of BackpackShopItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_BackpackShopItemModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as UserShopItemPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$RequestToScanShopItemResponseModel {
  ScanRequest get apiModel;

  /// Create a copy of RequestToScanShopItemResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RequestToScanShopItemResponseModelCopyWith<
          RequestToScanShopItemResponseModel>
      get copyWith => _$RequestToScanShopItemResponseModelCopyWithImpl<
              RequestToScanShopItemResponseModel>(
          this as RequestToScanShopItemResponseModel, _$identity);

  /// Serializes this RequestToScanShopItemResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RequestToScanShopItemResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'RequestToScanShopItemResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $RequestToScanShopItemResponseModelCopyWith<$Res> {
  factory $RequestToScanShopItemResponseModelCopyWith(
          RequestToScanShopItemResponseModel value,
          $Res Function(RequestToScanShopItemResponseModel) _then) =
      _$RequestToScanShopItemResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(
          fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
      RedeemWithScan apiModel});
}

/// @nodoc
class _$RequestToScanShopItemResponseModelCopyWithImpl<$Res>
    implements $RequestToScanShopItemResponseModelCopyWith<$Res> {
  _$RequestToScanShopItemResponseModelCopyWithImpl(this._self, this._then);

  final RequestToScanShopItemResponseModel _self;
  final $Res Function(RequestToScanShopItemResponseModel) _then;

  /// Create a copy of RequestToScanShopItemResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_self.copyWith(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as RedeemWithScan,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _RequestToScanShopItemResponseModel
    implements RequestToScanShopItemResponseModel {
  const _RequestToScanShopItemResponseModel({required this.apiModel});
  factory _RequestToScanShopItemResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$RequestToScanShopItemResponseModelFromJson(json);

  @override
  @JsonKey(fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
  final RedeemWithScan apiModel;

  /// Create a copy of RequestToScanShopItemResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RequestToScanShopItemResponseModelCopyWith<
          _RequestToScanShopItemResponseModel>
      get copyWith => __$RequestToScanShopItemResponseModelCopyWithImpl<
          _RequestToScanShopItemResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RequestToScanShopItemResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RequestToScanShopItemResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'RequestToScanShopItemResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$RequestToScanShopItemResponseModelCopyWith<$Res>
    implements $RequestToScanShopItemResponseModelCopyWith<$Res> {
  factory _$RequestToScanShopItemResponseModelCopyWith(
          _RequestToScanShopItemResponseModel value,
          $Res Function(_RequestToScanShopItemResponseModel) _then) =
      __$RequestToScanShopItemResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(
          fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
      RedeemWithScan apiModel});
}

/// @nodoc
class __$RequestToScanShopItemResponseModelCopyWithImpl<$Res>
    implements _$RequestToScanShopItemResponseModelCopyWith<$Res> {
  __$RequestToScanShopItemResponseModelCopyWithImpl(this._self, this._then);

  final _RequestToScanShopItemResponseModel _self;
  final $Res Function(_RequestToScanShopItemResponseModel) _then;

  /// Create a copy of RequestToScanShopItemResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_RequestToScanShopItemResponseModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as RedeemWithScan,
    ));
  }
}

// dart format on
