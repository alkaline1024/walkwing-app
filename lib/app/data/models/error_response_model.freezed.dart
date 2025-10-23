// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ErrorResponseModel {
  /// Detail can be either a String or a List of validation errors
  @JsonKey(name: 'detail')
  Object get detail;

  /// Create a copy of ErrorResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ErrorResponseModelCopyWith<ErrorResponseModel> get copyWith =>
      _$ErrorResponseModelCopyWithImpl<ErrorResponseModel>(
          this as ErrorResponseModel, _$identity);

  /// Serializes this ErrorResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ErrorResponseModel &&
            const DeepCollectionEquality().equals(other.detail, detail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(detail));

  @override
  String toString() {
    return 'ErrorResponseModel(detail: $detail)';
  }
}

/// @nodoc
abstract mixin class $ErrorResponseModelCopyWith<$Res> {
  factory $ErrorResponseModelCopyWith(
          ErrorResponseModel value, $Res Function(ErrorResponseModel) _then) =
      _$ErrorResponseModelCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'detail') Object detail});
}

/// @nodoc
class _$ErrorResponseModelCopyWithImpl<$Res>
    implements $ErrorResponseModelCopyWith<$Res> {
  _$ErrorResponseModelCopyWithImpl(this._self, this._then);

  final ErrorResponseModel _self;
  final $Res Function(ErrorResponseModel) _then;

  /// Create a copy of ErrorResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? detail = null,
  }) {
    return _then(_self.copyWith(
      detail: null == detail ? _self.detail : detail,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ErrorResponseModel implements ErrorResponseModel {
  const _ErrorResponseModel({@JsonKey(name: 'detail') required this.detail});
  factory _ErrorResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseModelFromJson(json);

  /// Detail can be either a String or a List of validation errors
  @override
  @JsonKey(name: 'detail')
  final Object detail;

  /// Create a copy of ErrorResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ErrorResponseModelCopyWith<_ErrorResponseModel> get copyWith =>
      __$ErrorResponseModelCopyWithImpl<_ErrorResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ErrorResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ErrorResponseModel &&
            const DeepCollectionEquality().equals(other.detail, detail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(detail));

  @override
  String toString() {
    return 'ErrorResponseModel(detail: $detail)';
  }
}

/// @nodoc
abstract mixin class _$ErrorResponseModelCopyWith<$Res>
    implements $ErrorResponseModelCopyWith<$Res> {
  factory _$ErrorResponseModelCopyWith(
          _ErrorResponseModel value, $Res Function(_ErrorResponseModel) _then) =
      __$ErrorResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'detail') Object detail});
}

/// @nodoc
class __$ErrorResponseModelCopyWithImpl<$Res>
    implements _$ErrorResponseModelCopyWith<$Res> {
  __$ErrorResponseModelCopyWithImpl(this._self, this._then);

  final _ErrorResponseModel _self;
  final $Res Function(_ErrorResponseModel) _then;

  /// Create a copy of ErrorResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? detail = null,
  }) {
    return _then(_ErrorResponseModel(
      detail: null == detail ? _self.detail : detail,
    ));
  }
}

// dart format on
