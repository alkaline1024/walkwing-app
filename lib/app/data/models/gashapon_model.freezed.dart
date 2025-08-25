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

/// @nodoc
mixin _$GashaponRewardModel {
  GashaponRewardWithChancePercentagePublicView get apiModel;
  String get imageUrl;

  /// Create a copy of GashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GashaponRewardModelCopyWith<GashaponRewardModel> get copyWith =>
      _$GashaponRewardModelCopyWithImpl<GashaponRewardModel>(
          this as GashaponRewardModel, _$identity);

  /// Serializes this GashaponRewardModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GashaponRewardModel &&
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
    return 'GashaponRewardModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $GashaponRewardModelCopyWith<$Res> {
  factory $GashaponRewardModelCopyWith(
          GashaponRewardModel value, $Res Function(GashaponRewardModel) _then) =
      _$GashaponRewardModelCopyWithImpl;
  @useResult
  $Res call(
      {GashaponRewardWithChancePercentagePublicView apiModel, String imageUrl});
}

/// @nodoc
class _$GashaponRewardModelCopyWithImpl<$Res>
    implements $GashaponRewardModelCopyWith<$Res> {
  _$GashaponRewardModelCopyWithImpl(this._self, this._then);

  final GashaponRewardModel _self;
  final $Res Function(GashaponRewardModel) _then;

  /// Create a copy of GashaponRewardModel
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
              as GashaponRewardWithChancePercentagePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _GashaponRewardModel implements GashaponRewardModel {
  const _GashaponRewardModel({required this.apiModel, required this.imageUrl});
  factory _GashaponRewardModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponRewardModelFromJson(json);

  @override
  final GashaponRewardWithChancePercentagePublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of GashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GashaponRewardModelCopyWith<_GashaponRewardModel> get copyWith =>
      __$GashaponRewardModelCopyWithImpl<_GashaponRewardModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GashaponRewardModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GashaponRewardModel &&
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
    return 'GashaponRewardModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$GashaponRewardModelCopyWith<$Res>
    implements $GashaponRewardModelCopyWith<$Res> {
  factory _$GashaponRewardModelCopyWith(_GashaponRewardModel value,
          $Res Function(_GashaponRewardModel) _then) =
      __$GashaponRewardModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {GashaponRewardWithChancePercentagePublicView apiModel, String imageUrl});
}

/// @nodoc
class __$GashaponRewardModelCopyWithImpl<$Res>
    implements _$GashaponRewardModelCopyWith<$Res> {
  __$GashaponRewardModelCopyWithImpl(this._self, this._then);

  final _GashaponRewardModel _self;
  final $Res Function(_GashaponRewardModel) _then;

  /// Create a copy of GashaponRewardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_GashaponRewardModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as GashaponRewardWithChancePercentagePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$GashaponRolledRewardItemModel {
  UserGashaponRewardPublicView get apiModel;
  String get imageUrl;

  /// Create a copy of GashaponRolledRewardItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GashaponRolledRewardItemModelCopyWith<GashaponRolledRewardItemModel>
      get copyWith => _$GashaponRolledRewardItemModelCopyWithImpl<
              GashaponRolledRewardItemModel>(
          this as GashaponRolledRewardItemModel, _$identity);

  /// Serializes this GashaponRolledRewardItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GashaponRolledRewardItemModel &&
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
    return 'GashaponRolledRewardItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $GashaponRolledRewardItemModelCopyWith<$Res> {
  factory $GashaponRolledRewardItemModelCopyWith(
          GashaponRolledRewardItemModel value,
          $Res Function(GashaponRolledRewardItemModel) _then) =
      _$GashaponRolledRewardItemModelCopyWithImpl;
  @useResult
  $Res call({UserGashaponRewardPublicView apiModel, String imageUrl});
}

/// @nodoc
class _$GashaponRolledRewardItemModelCopyWithImpl<$Res>
    implements $GashaponRolledRewardItemModelCopyWith<$Res> {
  _$GashaponRolledRewardItemModelCopyWithImpl(this._self, this._then);

  final GashaponRolledRewardItemModel _self;
  final $Res Function(GashaponRolledRewardItemModel) _then;

  /// Create a copy of GashaponRolledRewardItemModel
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
class _GashaponRolledRewardItemModel implements GashaponRolledRewardItemModel {
  const _GashaponRolledRewardItemModel(
      {required this.apiModel, required this.imageUrl});
  factory _GashaponRolledRewardItemModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponRolledRewardItemModelFromJson(json);

  @override
  final UserGashaponRewardPublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of GashaponRolledRewardItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GashaponRolledRewardItemModelCopyWith<_GashaponRolledRewardItemModel>
      get copyWith => __$GashaponRolledRewardItemModelCopyWithImpl<
          _GashaponRolledRewardItemModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GashaponRolledRewardItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GashaponRolledRewardItemModel &&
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
    return 'GashaponRolledRewardItemModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$GashaponRolledRewardItemModelCopyWith<$Res>
    implements $GashaponRolledRewardItemModelCopyWith<$Res> {
  factory _$GashaponRolledRewardItemModelCopyWith(
          _GashaponRolledRewardItemModel value,
          $Res Function(_GashaponRolledRewardItemModel) _then) =
      __$GashaponRolledRewardItemModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserGashaponRewardPublicView apiModel, String imageUrl});
}

/// @nodoc
class __$GashaponRolledRewardItemModelCopyWithImpl<$Res>
    implements _$GashaponRolledRewardItemModelCopyWith<$Res> {
  __$GashaponRolledRewardItemModelCopyWithImpl(this._self, this._then);

  final _GashaponRolledRewardItemModel _self;
  final $Res Function(_GashaponRolledRewardItemModel) _then;

  /// Create a copy of GashaponRolledRewardItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_GashaponRolledRewardItemModel(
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

// dart format on
