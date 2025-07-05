// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refresh_token_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RefreshTokenRequestModel {
  @JsonKey(name: 'grant_type')
  String get grantType;
  @JsonKey(name: 'refresh_token')
  String get refreshToken;

  /// Create a copy of RefreshTokenRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RefreshTokenRequestModelCopyWith<RefreshTokenRequestModel> get copyWith =>
      _$RefreshTokenRequestModelCopyWithImpl<RefreshTokenRequestModel>(
          this as RefreshTokenRequestModel, _$identity);

  /// Serializes this RefreshTokenRequestModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RefreshTokenRequestModel &&
            (identical(other.grantType, grantType) ||
                other.grantType == grantType) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, grantType, refreshToken);

  @override
  String toString() {
    return 'RefreshTokenRequestModel(grantType: $grantType, refreshToken: $refreshToken)';
  }
}

/// @nodoc
abstract mixin class $RefreshTokenRequestModelCopyWith<$Res> {
  factory $RefreshTokenRequestModelCopyWith(RefreshTokenRequestModel value,
          $Res Function(RefreshTokenRequestModel) _then) =
      _$RefreshTokenRequestModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'grant_type') String grantType,
      @JsonKey(name: 'refresh_token') String refreshToken});
}

/// @nodoc
class _$RefreshTokenRequestModelCopyWithImpl<$Res>
    implements $RefreshTokenRequestModelCopyWith<$Res> {
  _$RefreshTokenRequestModelCopyWithImpl(this._self, this._then);

  final RefreshTokenRequestModel _self;
  final $Res Function(RefreshTokenRequestModel) _then;

  /// Create a copy of RefreshTokenRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? grantType = null,
    Object? refreshToken = null,
  }) {
    return _then(_self.copyWith(
      grantType: null == grantType
          ? _self.grantType
          : grantType // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _RefreshTokenRequestModel implements RefreshTokenRequestModel {
  const _RefreshTokenRequestModel(
      {@JsonKey(name: 'grant_type') required this.grantType,
      @JsonKey(name: 'refresh_token') required this.refreshToken});
  factory _RefreshTokenRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenRequestModelFromJson(json);

  @override
  @JsonKey(name: 'grant_type')
  final String grantType;
  @override
  @JsonKey(name: 'refresh_token')
  final String refreshToken;

  /// Create a copy of RefreshTokenRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RefreshTokenRequestModelCopyWith<_RefreshTokenRequestModel> get copyWith =>
      __$RefreshTokenRequestModelCopyWithImpl<_RefreshTokenRequestModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RefreshTokenRequestModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RefreshTokenRequestModel &&
            (identical(other.grantType, grantType) ||
                other.grantType == grantType) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, grantType, refreshToken);

  @override
  String toString() {
    return 'RefreshTokenRequestModel(grantType: $grantType, refreshToken: $refreshToken)';
  }
}

/// @nodoc
abstract mixin class _$RefreshTokenRequestModelCopyWith<$Res>
    implements $RefreshTokenRequestModelCopyWith<$Res> {
  factory _$RefreshTokenRequestModelCopyWith(_RefreshTokenRequestModel value,
          $Res Function(_RefreshTokenRequestModel) _then) =
      __$RefreshTokenRequestModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'grant_type') String grantType,
      @JsonKey(name: 'refresh_token') String refreshToken});
}

/// @nodoc
class __$RefreshTokenRequestModelCopyWithImpl<$Res>
    implements _$RefreshTokenRequestModelCopyWith<$Res> {
  __$RefreshTokenRequestModelCopyWithImpl(this._self, this._then);

  final _RefreshTokenRequestModel _self;
  final $Res Function(_RefreshTokenRequestModel) _then;

  /// Create a copy of RefreshTokenRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? grantType = null,
    Object? refreshToken = null,
  }) {
    return _then(_RefreshTokenRequestModel(
      grantType: null == grantType
          ? _self.grantType
          : grantType // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
