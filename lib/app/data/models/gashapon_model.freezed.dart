// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gashapon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GashaponMachineModel {
  GashaponMachinePublicView get apiModel;
  String get imageUrl;

  /// Create a copy of GashaponMachineModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GashaponMachineModelCopyWith<GashaponMachineModel> get copyWith =>
      _$GashaponMachineModelCopyWithImpl<GashaponMachineModel>(
          this as GashaponMachineModel, _$identity);

  /// Serializes this GashaponMachineModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GashaponMachineModel &&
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
    return 'GashaponMachineModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $GashaponMachineModelCopyWith<$Res> {
  factory $GashaponMachineModelCopyWith(GashaponMachineModel value,
          $Res Function(GashaponMachineModel) _then) =
      _$GashaponMachineModelCopyWithImpl;
  @useResult
  $Res call({GashaponMachinePublicView apiModel, String imageUrl});
}

/// @nodoc
class _$GashaponMachineModelCopyWithImpl<$Res>
    implements $GashaponMachineModelCopyWith<$Res> {
  _$GashaponMachineModelCopyWithImpl(this._self, this._then);

  final GashaponMachineModel _self;
  final $Res Function(GashaponMachineModel) _then;

  /// Create a copy of GashaponMachineModel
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
              as GashaponMachinePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _GashaponMachineModel implements GashaponMachineModel {
  const _GashaponMachineModel({required this.apiModel, required this.imageUrl});
  factory _GashaponMachineModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponMachineModelFromJson(json);

  @override
  final GashaponMachinePublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of GashaponMachineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GashaponMachineModelCopyWith<_GashaponMachineModel> get copyWith =>
      __$GashaponMachineModelCopyWithImpl<_GashaponMachineModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GashaponMachineModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GashaponMachineModel &&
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
    return 'GashaponMachineModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$GashaponMachineModelCopyWith<$Res>
    implements $GashaponMachineModelCopyWith<$Res> {
  factory _$GashaponMachineModelCopyWith(_GashaponMachineModel value,
          $Res Function(_GashaponMachineModel) _then) =
      __$GashaponMachineModelCopyWithImpl;
  @override
  @useResult
  $Res call({GashaponMachinePublicView apiModel, String imageUrl});
}

/// @nodoc
class __$GashaponMachineModelCopyWithImpl<$Res>
    implements _$GashaponMachineModelCopyWith<$Res> {
  __$GashaponMachineModelCopyWithImpl(this._self, this._then);

  final _GashaponMachineModel _self;
  final $Res Function(_GashaponMachineModel) _then;

  /// Create a copy of GashaponMachineModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_GashaponMachineModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as GashaponMachinePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
