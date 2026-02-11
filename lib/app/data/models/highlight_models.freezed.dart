// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'highlight_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HighlightModel {
  HighlightPublicView get apiModel;

  /// Create a copy of HighlightModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HighlightModelCopyWith<HighlightModel> get copyWith =>
      _$HighlightModelCopyWithImpl<HighlightModel>(
          this as HighlightModel, _$identity);

  /// Serializes this HighlightModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HighlightModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'HighlightModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $HighlightModelCopyWith<$Res> {
  factory $HighlightModelCopyWith(
          HighlightModel value, $Res Function(HighlightModel) _then) =
      _$HighlightModelCopyWithImpl;
  @useResult
  $Res call({HighlightPublicView apiModel});
}

/// @nodoc
class _$HighlightModelCopyWithImpl<$Res>
    implements $HighlightModelCopyWith<$Res> {
  _$HighlightModelCopyWithImpl(this._self, this._then);

  final HighlightModel _self;
  final $Res Function(HighlightModel) _then;

  /// Create a copy of HighlightModel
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
              as HighlightPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _HighlightModel implements HighlightModel {
  const _HighlightModel({required this.apiModel});
  factory _HighlightModel.fromJson(Map<String, dynamic> json) =>
      _$HighlightModelFromJson(json);

  @override
  final HighlightPublicView apiModel;

  /// Create a copy of HighlightModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HighlightModelCopyWith<_HighlightModel> get copyWith =>
      __$HighlightModelCopyWithImpl<_HighlightModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HighlightModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HighlightModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'HighlightModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$HighlightModelCopyWith<$Res>
    implements $HighlightModelCopyWith<$Res> {
  factory _$HighlightModelCopyWith(
          _HighlightModel value, $Res Function(_HighlightModel) _then) =
      __$HighlightModelCopyWithImpl;
  @override
  @useResult
  $Res call({HighlightPublicView apiModel});
}

/// @nodoc
class __$HighlightModelCopyWithImpl<$Res>
    implements _$HighlightModelCopyWith<$Res> {
  __$HighlightModelCopyWithImpl(this._self, this._then);

  final _HighlightModel _self;
  final $Res Function(_HighlightModel) _then;

  /// Create a copy of HighlightModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_HighlightModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as HighlightPublicView,
    ));
  }
}

// dart format on
