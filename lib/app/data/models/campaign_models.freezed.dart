// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampaignModel {
  CampaignPublicViewWithMeta get apiModel;
  String get imageUrl;

  /// Create a copy of CampaignModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignModelCopyWith<CampaignModel> get copyWith =>
      _$CampaignModelCopyWithImpl<CampaignModel>(
          this as CampaignModel, _$identity);

  /// Serializes this CampaignModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignModel &&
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
    return 'CampaignModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $CampaignModelCopyWith<$Res> {
  factory $CampaignModelCopyWith(
          CampaignModel value, $Res Function(CampaignModel) _then) =
      _$CampaignModelCopyWithImpl;
  @useResult
  $Res call({CampaignPublicViewWithMeta apiModel, String imageUrl});
}

/// @nodoc
class _$CampaignModelCopyWithImpl<$Res>
    implements $CampaignModelCopyWith<$Res> {
  _$CampaignModelCopyWithImpl(this._self, this._then);

  final CampaignModel _self;
  final $Res Function(CampaignModel) _then;

  /// Create a copy of CampaignModel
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
              as CampaignPublicViewWithMeta,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CampaignModel implements CampaignModel {
  const _CampaignModel({required this.apiModel, required this.imageUrl});
  factory _CampaignModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignModelFromJson(json);

  @override
  final CampaignPublicViewWithMeta apiModel;
  @override
  final String imageUrl;

  /// Create a copy of CampaignModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignModelCopyWith<_CampaignModel> get copyWith =>
      __$CampaignModelCopyWithImpl<_CampaignModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CampaignModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignModel &&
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
    return 'CampaignModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$CampaignModelCopyWith<$Res>
    implements $CampaignModelCopyWith<$Res> {
  factory _$CampaignModelCopyWith(
          _CampaignModel value, $Res Function(_CampaignModel) _then) =
      __$CampaignModelCopyWithImpl;
  @override
  @useResult
  $Res call({CampaignPublicViewWithMeta apiModel, String imageUrl});
}

/// @nodoc
class __$CampaignModelCopyWithImpl<$Res>
    implements _$CampaignModelCopyWith<$Res> {
  __$CampaignModelCopyWithImpl(this._self, this._then);

  final _CampaignModel _self;
  final $Res Function(_CampaignModel) _then;

  /// Create a copy of CampaignModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_CampaignModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as CampaignPublicViewWithMeta,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$CampaignMissionModel {
  CampaignMissionPublicViewWithProgress get apiModel;

  /// Create a copy of CampaignMissionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignMissionModelCopyWith<CampaignMissionModel> get copyWith =>
      _$CampaignMissionModelCopyWithImpl<CampaignMissionModel>(
          this as CampaignMissionModel, _$identity);

  /// Serializes this CampaignMissionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignMissionModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'CampaignMissionModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $CampaignMissionModelCopyWith<$Res> {
  factory $CampaignMissionModelCopyWith(CampaignMissionModel value,
          $Res Function(CampaignMissionModel) _then) =
      _$CampaignMissionModelCopyWithImpl;
  @useResult
  $Res call({CampaignMissionPublicViewWithProgress apiModel});
}

/// @nodoc
class _$CampaignMissionModelCopyWithImpl<$Res>
    implements $CampaignMissionModelCopyWith<$Res> {
  _$CampaignMissionModelCopyWithImpl(this._self, this._then);

  final CampaignMissionModel _self;
  final $Res Function(CampaignMissionModel) _then;

  /// Create a copy of CampaignMissionModel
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
              as CampaignMissionPublicViewWithProgress,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CampaignMissionModel implements CampaignMissionModel {
  const _CampaignMissionModel({required this.apiModel});
  factory _CampaignMissionModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignMissionModelFromJson(json);

  @override
  final CampaignMissionPublicViewWithProgress apiModel;

  /// Create a copy of CampaignMissionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignMissionModelCopyWith<_CampaignMissionModel> get copyWith =>
      __$CampaignMissionModelCopyWithImpl<_CampaignMissionModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CampaignMissionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignMissionModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'CampaignMissionModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$CampaignMissionModelCopyWith<$Res>
    implements $CampaignMissionModelCopyWith<$Res> {
  factory _$CampaignMissionModelCopyWith(_CampaignMissionModel value,
          $Res Function(_CampaignMissionModel) _then) =
      __$CampaignMissionModelCopyWithImpl;
  @override
  @useResult
  $Res call({CampaignMissionPublicViewWithProgress apiModel});
}

/// @nodoc
class __$CampaignMissionModelCopyWithImpl<$Res>
    implements _$CampaignMissionModelCopyWith<$Res> {
  __$CampaignMissionModelCopyWithImpl(this._self, this._then);

  final _CampaignMissionModel _self;
  final $Res Function(_CampaignMissionModel) _then;

  /// Create a copy of CampaignMissionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_CampaignMissionModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as CampaignMissionPublicViewWithProgress,
    ));
  }
}

/// @nodoc
mixin _$CampaignTicketModel {
  CampaignTicketPublicView get apiModel;

  /// Create a copy of CampaignTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignTicketModelCopyWith<CampaignTicketModel> get copyWith =>
      _$CampaignTicketModelCopyWithImpl<CampaignTicketModel>(
          this as CampaignTicketModel, _$identity);

  /// Serializes this CampaignTicketModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignTicketModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'CampaignTicketModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $CampaignTicketModelCopyWith<$Res> {
  factory $CampaignTicketModelCopyWith(
          CampaignTicketModel value, $Res Function(CampaignTicketModel) _then) =
      _$CampaignTicketModelCopyWithImpl;
  @useResult
  $Res call({CampaignTicketPublicView apiModel});
}

/// @nodoc
class _$CampaignTicketModelCopyWithImpl<$Res>
    implements $CampaignTicketModelCopyWith<$Res> {
  _$CampaignTicketModelCopyWithImpl(this._self, this._then);

  final CampaignTicketModel _self;
  final $Res Function(CampaignTicketModel) _then;

  /// Create a copy of CampaignTicketModel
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
              as CampaignTicketPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CampaignTicketModel implements CampaignTicketModel {
  const _CampaignTicketModel({required this.apiModel});
  factory _CampaignTicketModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignTicketModelFromJson(json);

  @override
  final CampaignTicketPublicView apiModel;

  /// Create a copy of CampaignTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignTicketModelCopyWith<_CampaignTicketModel> get copyWith =>
      __$CampaignTicketModelCopyWithImpl<_CampaignTicketModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CampaignTicketModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignTicketModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'CampaignTicketModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$CampaignTicketModelCopyWith<$Res>
    implements $CampaignTicketModelCopyWith<$Res> {
  factory _$CampaignTicketModelCopyWith(_CampaignTicketModel value,
          $Res Function(_CampaignTicketModel) _then) =
      __$CampaignTicketModelCopyWithImpl;
  @override
  @useResult
  $Res call({CampaignTicketPublicView apiModel});
}

/// @nodoc
class __$CampaignTicketModelCopyWithImpl<$Res>
    implements _$CampaignTicketModelCopyWith<$Res> {
  __$CampaignTicketModelCopyWithImpl(this._self, this._then);

  final _CampaignTicketModel _self;
  final $Res Function(_CampaignTicketModel) _then;

  /// Create a copy of CampaignTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_CampaignTicketModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as CampaignTicketPublicView,
    ));
  }
}

/// @nodoc
mixin _$UserCampaignProgressModel {
  UserCampaignProgressPublicView get apiModel;

  /// Create a copy of UserCampaignProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCampaignProgressModelCopyWith<UserCampaignProgressModel> get copyWith =>
      _$UserCampaignProgressModelCopyWithImpl<UserCampaignProgressModel>(
          this as UserCampaignProgressModel, _$identity);

  /// Serializes this UserCampaignProgressModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserCampaignProgressModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'UserCampaignProgressModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $UserCampaignProgressModelCopyWith<$Res> {
  factory $UserCampaignProgressModelCopyWith(UserCampaignProgressModel value,
          $Res Function(UserCampaignProgressModel) _then) =
      _$UserCampaignProgressModelCopyWithImpl;
  @useResult
  $Res call({UserCampaignProgressPublicView apiModel});
}

/// @nodoc
class _$UserCampaignProgressModelCopyWithImpl<$Res>
    implements $UserCampaignProgressModelCopyWith<$Res> {
  _$UserCampaignProgressModelCopyWithImpl(this._self, this._then);

  final UserCampaignProgressModel _self;
  final $Res Function(UserCampaignProgressModel) _then;

  /// Create a copy of UserCampaignProgressModel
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
              as UserCampaignProgressPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _UserCampaignProgressModel implements UserCampaignProgressModel {
  const _UserCampaignProgressModel({required this.apiModel});
  factory _UserCampaignProgressModel.fromJson(Map<String, dynamic> json) =>
      _$UserCampaignProgressModelFromJson(json);

  @override
  final UserCampaignProgressPublicView apiModel;

  /// Create a copy of UserCampaignProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCampaignProgressModelCopyWith<_UserCampaignProgressModel>
      get copyWith =>
          __$UserCampaignProgressModelCopyWithImpl<_UserCampaignProgressModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserCampaignProgressModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserCampaignProgressModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'UserCampaignProgressModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$UserCampaignProgressModelCopyWith<$Res>
    implements $UserCampaignProgressModelCopyWith<$Res> {
  factory _$UserCampaignProgressModelCopyWith(_UserCampaignProgressModel value,
          $Res Function(_UserCampaignProgressModel) _then) =
      __$UserCampaignProgressModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserCampaignProgressPublicView apiModel});
}

/// @nodoc
class __$UserCampaignProgressModelCopyWithImpl<$Res>
    implements _$UserCampaignProgressModelCopyWith<$Res> {
  __$UserCampaignProgressModelCopyWithImpl(this._self, this._then);

  final _UserCampaignProgressModel _self;
  final $Res Function(_UserCampaignProgressModel) _then;

  /// Create a copy of UserCampaignProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_UserCampaignProgressModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as UserCampaignProgressPublicView,
    ));
  }
}

// dart format on
