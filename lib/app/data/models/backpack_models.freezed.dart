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
mixin _$BackpackItemModel {
  UserShopItemPublicView get apiModel;
  String get imageUrl;

  /// Create a copy of BackpackItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BackpackItemModelCopyWith<BackpackItemModel> get copyWith =>
      _$BackpackItemModelCopyWithImpl<BackpackItemModel>(
          this as BackpackItemModel, _$identity);

  /// Serializes this BackpackItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BackpackItemModel &&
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
    return 'BackpackItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $BackpackItemModelCopyWith<$Res> {
  factory $BackpackItemModelCopyWith(
          BackpackItemModel value, $Res Function(BackpackItemModel) _then) =
      _$BackpackItemModelCopyWithImpl;
  @useResult
  $Res call({UserShopItemPublicView apiModel, String imageUrl});
}

/// @nodoc
class _$BackpackItemModelCopyWithImpl<$Res>
    implements $BackpackItemModelCopyWith<$Res> {
  _$BackpackItemModelCopyWithImpl(this._self, this._then);

  final BackpackItemModel _self;
  final $Res Function(BackpackItemModel) _then;

  /// Create a copy of BackpackItemModel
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
class _BackpackItemModel implements BackpackItemModel {
  const _BackpackItemModel({required this.apiModel, required this.imageUrl});
  factory _BackpackItemModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackItemModelFromJson(json);

  @override
  final UserShopItemPublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of BackpackItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BackpackItemModelCopyWith<_BackpackItemModel> get copyWith =>
      __$BackpackItemModelCopyWithImpl<_BackpackItemModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BackpackItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BackpackItemModel &&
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
    return 'BackpackItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$BackpackItemModelCopyWith<$Res>
    implements $BackpackItemModelCopyWith<$Res> {
  factory _$BackpackItemModelCopyWith(
          _BackpackItemModel value, $Res Function(_BackpackItemModel) _then) =
      __$BackpackItemModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserShopItemPublicView apiModel, String imageUrl});
}

/// @nodoc
class __$BackpackItemModelCopyWithImpl<$Res>
    implements _$BackpackItemModelCopyWith<$Res> {
  __$BackpackItemModelCopyWithImpl(this._self, this._then);

  final _BackpackItemModel _self;
  final $Res Function(_BackpackItemModel) _then;

  /// Create a copy of BackpackItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_BackpackItemModel(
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
mixin _$BackpackGashaponRewardModel {
  UserGashaponRewardPublicView get apiModel;
  String get imageUrl;

  /// Create a copy of BackpackGashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BackpackGashaponRewardModelCopyWith<BackpackGashaponRewardModel>
      get copyWith => _$BackpackGashaponRewardModelCopyWithImpl<
              BackpackGashaponRewardModel>(
          this as BackpackGashaponRewardModel, _$identity);

  /// Serializes this BackpackGashaponRewardModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BackpackGashaponRewardModel &&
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
    return 'BackpackGashaponRewardModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $BackpackGashaponRewardModelCopyWith<$Res> {
  factory $BackpackGashaponRewardModelCopyWith(
          BackpackGashaponRewardModel value,
          $Res Function(BackpackGashaponRewardModel) _then) =
      _$BackpackGashaponRewardModelCopyWithImpl;
  @useResult
  $Res call({UserGashaponRewardPublicView apiModel, String imageUrl});
}

/// @nodoc
class _$BackpackGashaponRewardModelCopyWithImpl<$Res>
    implements $BackpackGashaponRewardModelCopyWith<$Res> {
  _$BackpackGashaponRewardModelCopyWithImpl(this._self, this._then);

  final BackpackGashaponRewardModel _self;
  final $Res Function(BackpackGashaponRewardModel) _then;

  /// Create a copy of BackpackGashaponRewardModel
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
              as UserGashaponRewardPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _BackpackGashaponRewardModel implements BackpackGashaponRewardModel {
  const _BackpackGashaponRewardModel(
      {required this.apiModel, required this.imageUrl});
  factory _BackpackGashaponRewardModel.fromJson(Map<String, dynamic> json) =>
      _$BackpackGashaponRewardModelFromJson(json);

  @override
  final UserGashaponRewardPublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of BackpackGashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BackpackGashaponRewardModelCopyWith<_BackpackGashaponRewardModel>
      get copyWith => __$BackpackGashaponRewardModelCopyWithImpl<
          _BackpackGashaponRewardModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BackpackGashaponRewardModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BackpackGashaponRewardModel &&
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
    return 'BackpackGashaponRewardModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$BackpackGashaponRewardModelCopyWith<$Res>
    implements $BackpackGashaponRewardModelCopyWith<$Res> {
  factory _$BackpackGashaponRewardModelCopyWith(
          _BackpackGashaponRewardModel value,
          $Res Function(_BackpackGashaponRewardModel) _then) =
      __$BackpackGashaponRewardModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserGashaponRewardPublicView apiModel, String imageUrl});
}

/// @nodoc
class __$BackpackGashaponRewardModelCopyWithImpl<$Res>
    implements _$BackpackGashaponRewardModelCopyWith<$Res> {
  __$BackpackGashaponRewardModelCopyWithImpl(this._self, this._then);

  final _BackpackGashaponRewardModel _self;
  final $Res Function(_BackpackGashaponRewardModel) _then;

  /// Create a copy of BackpackGashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_BackpackGashaponRewardModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as UserGashaponRewardPublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$RequestToScanResponseModel {
  @JsonKey(fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
  RedeemWithScan get apiModel;

  /// Create a copy of RequestToScanResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RequestToScanResponseModelCopyWith<RequestToScanResponseModel>
      get copyWith =>
          _$RequestToScanResponseModelCopyWithImpl<RequestToScanResponseModel>(
              this as RequestToScanResponseModel, _$identity);

  /// Serializes this RequestToScanResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RequestToScanResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'RequestToScanResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $RequestToScanResponseModelCopyWith<$Res> {
  factory $RequestToScanResponseModelCopyWith(RequestToScanResponseModel value,
          $Res Function(RequestToScanResponseModel) _then) =
      _$RequestToScanResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(
          fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
      RedeemWithScan apiModel});
}

/// @nodoc
class _$RequestToScanResponseModelCopyWithImpl<$Res>
    implements $RequestToScanResponseModelCopyWith<$Res> {
  _$RequestToScanResponseModelCopyWithImpl(this._self, this._then);

  final RequestToScanResponseModel _self;
  final $Res Function(RequestToScanResponseModel) _then;

  /// Create a copy of RequestToScanResponseModel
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
class _RequestToScanResponseModel implements RequestToScanResponseModel {
  const _RequestToScanResponseModel(
      {@JsonKey(
          fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
      required this.apiModel});
  factory _RequestToScanResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RequestToScanResponseModelFromJson(json);

  @override
  @JsonKey(fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
  final RedeemWithScan apiModel;

  /// Create a copy of RequestToScanResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RequestToScanResponseModelCopyWith<_RequestToScanResponseModel>
      get copyWith => __$RequestToScanResponseModelCopyWithImpl<
          _RequestToScanResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RequestToScanResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RequestToScanResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'RequestToScanResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$RequestToScanResponseModelCopyWith<$Res>
    implements $RequestToScanResponseModelCopyWith<$Res> {
  factory _$RequestToScanResponseModelCopyWith(
          _RequestToScanResponseModel value,
          $Res Function(_RequestToScanResponseModel) _then) =
      __$RequestToScanResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(
          fromJson: _redeemWithScanFromJson, toJson: _redeemWithScanToJson)
      RedeemWithScan apiModel});
}

/// @nodoc
class __$RequestToScanResponseModelCopyWithImpl<$Res>
    implements _$RequestToScanResponseModelCopyWith<$Res> {
  __$RequestToScanResponseModelCopyWithImpl(this._self, this._then);

  final _RequestToScanResponseModel _self;
  final $Res Function(_RequestToScanResponseModel) _then;

  /// Create a copy of RequestToScanResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_RequestToScanResponseModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as RedeemWithScan,
    ));
  }
}

// dart format on
