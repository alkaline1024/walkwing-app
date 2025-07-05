// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refresh_token_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RefreshTokenResponseModel {
  @JsonKey(name: 'access_token')
  String get accessToken;
  @JsonKey(name: 'access_token_expires')
  DateTime get accessTokenExpires;
  @JsonKey(name: 'refresh_token')
  String get refreshToken;
  @JsonKey(name: 'refresh_token_expires')
  DateTime get refreshTokenExpires;

  /// Create a copy of RefreshTokenResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RefreshTokenResponseModelCopyWith<RefreshTokenResponseModel> get copyWith =>
      _$RefreshTokenResponseModelCopyWithImpl<RefreshTokenResponseModel>(
          this as RefreshTokenResponseModel, _$identity);

  /// Serializes this RefreshTokenResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RefreshTokenResponseModel &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.accessTokenExpires, accessTokenExpires) ||
                other.accessTokenExpires == accessTokenExpires) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.refreshTokenExpires, refreshTokenExpires) ||
                other.refreshTokenExpires == refreshTokenExpires));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, accessTokenExpires,
      refreshToken, refreshTokenExpires);

  @override
  String toString() {
    return 'RefreshTokenResponseModel(accessToken: $accessToken, accessTokenExpires: $accessTokenExpires, refreshToken: $refreshToken, refreshTokenExpires: $refreshTokenExpires)';
  }
}

/// @nodoc
abstract mixin class $RefreshTokenResponseModelCopyWith<$Res> {
  factory $RefreshTokenResponseModelCopyWith(RefreshTokenResponseModel value,
          $Res Function(RefreshTokenResponseModel) _then) =
      _$RefreshTokenResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'access_token_expires') DateTime accessTokenExpires,
      @JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'refresh_token_expires') DateTime refreshTokenExpires});
}

/// @nodoc
class _$RefreshTokenResponseModelCopyWithImpl<$Res>
    implements $RefreshTokenResponseModelCopyWith<$Res> {
  _$RefreshTokenResponseModelCopyWithImpl(this._self, this._then);

  final RefreshTokenResponseModel _self;
  final $Res Function(RefreshTokenResponseModel) _then;

  /// Create a copy of RefreshTokenResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? accessTokenExpires = null,
    Object? refreshToken = null,
    Object? refreshTokenExpires = null,
  }) {
    return _then(_self.copyWith(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessTokenExpires: null == accessTokenExpires
          ? _self.accessTokenExpires
          : accessTokenExpires // ignore: cast_nullable_to_non_nullable
              as DateTime,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshTokenExpires: null == refreshTokenExpires
          ? _self.refreshTokenExpires
          : refreshTokenExpires // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _RefreshTokenResponseModel implements RefreshTokenResponseModel {
  const _RefreshTokenResponseModel(
      {@JsonKey(name: 'access_token') required this.accessToken,
      @JsonKey(name: 'access_token_expires') required this.accessTokenExpires,
      @JsonKey(name: 'refresh_token') required this.refreshToken,
      @JsonKey(name: 'refresh_token_expires')
      required this.refreshTokenExpires});
  factory _RefreshTokenResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenResponseModelFromJson(json);

  @override
  @JsonKey(name: 'access_token')
  final String accessToken;
  @override
  @JsonKey(name: 'access_token_expires')
  final DateTime accessTokenExpires;
  @override
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @override
  @JsonKey(name: 'refresh_token_expires')
  final DateTime refreshTokenExpires;

  /// Create a copy of RefreshTokenResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RefreshTokenResponseModelCopyWith<_RefreshTokenResponseModel>
      get copyWith =>
          __$RefreshTokenResponseModelCopyWithImpl<_RefreshTokenResponseModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RefreshTokenResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RefreshTokenResponseModel &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.accessTokenExpires, accessTokenExpires) ||
                other.accessTokenExpires == accessTokenExpires) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.refreshTokenExpires, refreshTokenExpires) ||
                other.refreshTokenExpires == refreshTokenExpires));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, accessTokenExpires,
      refreshToken, refreshTokenExpires);

  @override
  String toString() {
    return 'RefreshTokenResponseModel(accessToken: $accessToken, accessTokenExpires: $accessTokenExpires, refreshToken: $refreshToken, refreshTokenExpires: $refreshTokenExpires)';
  }
}

/// @nodoc
abstract mixin class _$RefreshTokenResponseModelCopyWith<$Res>
    implements $RefreshTokenResponseModelCopyWith<$Res> {
  factory _$RefreshTokenResponseModelCopyWith(_RefreshTokenResponseModel value,
          $Res Function(_RefreshTokenResponseModel) _then) =
      __$RefreshTokenResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'access_token_expires') DateTime accessTokenExpires,
      @JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'refresh_token_expires') DateTime refreshTokenExpires});
}

/// @nodoc
class __$RefreshTokenResponseModelCopyWithImpl<$Res>
    implements _$RefreshTokenResponseModelCopyWith<$Res> {
  __$RefreshTokenResponseModelCopyWithImpl(this._self, this._then);

  final _RefreshTokenResponseModel _self;
  final $Res Function(_RefreshTokenResponseModel) _then;

  /// Create a copy of RefreshTokenResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accessToken = null,
    Object? accessTokenExpires = null,
    Object? refreshToken = null,
    Object? refreshTokenExpires = null,
  }) {
    return _then(_RefreshTokenResponseModel(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessTokenExpires: null == accessTokenExpires
          ? _self.accessTokenExpires
          : accessTokenExpires // ignore: cast_nullable_to_non_nullable
              as DateTime,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshTokenExpires: null == refreshTokenExpires
          ? _self.refreshTokenExpires
          : refreshTokenExpires // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
