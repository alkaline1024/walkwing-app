// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QrLocationModel {
  QrLocation get apiModel;

  /// Create a copy of QrLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QrLocationModelCopyWith<QrLocationModel> get copyWith =>
      _$QrLocationModelCopyWithImpl<QrLocationModel>(
          this as QrLocationModel, _$identity);

  /// Serializes this QrLocationModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QrLocationModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'QrLocationModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $QrLocationModelCopyWith<$Res> {
  factory $QrLocationModelCopyWith(
          QrLocationModel value, $Res Function(QrLocationModel) _then) =
      _$QrLocationModelCopyWithImpl;
  @useResult
  $Res call({QrLocation apiModel});
}

/// @nodoc
class _$QrLocationModelCopyWithImpl<$Res>
    implements $QrLocationModelCopyWith<$Res> {
  _$QrLocationModelCopyWithImpl(this._self, this._then);

  final QrLocationModel _self;
  final $Res Function(QrLocationModel) _then;

  /// Create a copy of QrLocationModel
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
              as QrLocation,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _QrLocationModel implements QrLocationModel {
  const _QrLocationModel({required this.apiModel});
  factory _QrLocationModel.fromJson(Map<String, dynamic> json) =>
      _$QrLocationModelFromJson(json);

  @override
  final QrLocation apiModel;

  /// Create a copy of QrLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QrLocationModelCopyWith<_QrLocationModel> get copyWith =>
      __$QrLocationModelCopyWithImpl<_QrLocationModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QrLocationModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QrLocationModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'QrLocationModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$QrLocationModelCopyWith<$Res>
    implements $QrLocationModelCopyWith<$Res> {
  factory _$QrLocationModelCopyWith(
          _QrLocationModel value, $Res Function(_QrLocationModel) _then) =
      __$QrLocationModelCopyWithImpl;
  @override
  @useResult
  $Res call({QrLocation apiModel});
}

/// @nodoc
class __$QrLocationModelCopyWithImpl<$Res>
    implements _$QrLocationModelCopyWith<$Res> {
  __$QrLocationModelCopyWithImpl(this._self, this._then);

  final _QrLocationModel _self;
  final $Res Function(_QrLocationModel) _then;

  /// Create a copy of QrLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_QrLocationModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as QrLocation,
    ));
  }
}

// dart format on
