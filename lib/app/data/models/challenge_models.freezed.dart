// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeModel {
  ChallengePublicView get apiModel;
  String get imageUrl;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeModelCopyWith<ChallengeModel> get copyWith =>
      _$ChallengeModelCopyWithImpl<ChallengeModel>(
          this as ChallengeModel, _$identity);

  /// Serializes this ChallengeModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeModel &&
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
    return 'ChallengeModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $ChallengeModelCopyWith<$Res> {
  factory $ChallengeModelCopyWith(
          ChallengeModel value, $Res Function(ChallengeModel) _then) =
      _$ChallengeModelCopyWithImpl;
  @useResult
  $Res call({ChallengePublicView apiModel, String imageUrl});
}

/// @nodoc
class _$ChallengeModelCopyWithImpl<$Res>
    implements $ChallengeModelCopyWith<$Res> {
  _$ChallengeModelCopyWithImpl(this._self, this._then);

  final ChallengeModel _self;
  final $Res Function(ChallengeModel) _then;

  /// Create a copy of ChallengeModel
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
              as ChallengePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeModel implements ChallengeModel {
  const _ChallengeModel({required this.apiModel, required this.imageUrl});
  factory _ChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeModelFromJson(json);

  @override
  final ChallengePublicView apiModel;
  @override
  final String imageUrl;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeModelCopyWith<_ChallengeModel> get copyWith =>
      __$ChallengeModelCopyWithImpl<_ChallengeModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeModel &&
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
    return 'ChallengeModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeModelCopyWith<$Res>
    implements $ChallengeModelCopyWith<$Res> {
  factory _$ChallengeModelCopyWith(
          _ChallengeModel value, $Res Function(_ChallengeModel) _then) =
      __$ChallengeModelCopyWithImpl;
  @override
  @useResult
  $Res call({ChallengePublicView apiModel, String imageUrl});
}

/// @nodoc
class __$ChallengeModelCopyWithImpl<$Res>
    implements _$ChallengeModelCopyWith<$Res> {
  __$ChallengeModelCopyWithImpl(this._self, this._then);

  final _ChallengeModel _self;
  final $Res Function(_ChallengeModel) _then;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_ChallengeModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ChallengePublicView,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ChallengeWithJoinedTeamModel {
  ChallengeWithJoinedTeam get apiModel;
  String get imageUrl;

  /// Create a copy of ChallengeWithJoinedTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeWithJoinedTeamModelCopyWith<ChallengeWithJoinedTeamModel>
      get copyWith => _$ChallengeWithJoinedTeamModelCopyWithImpl<
              ChallengeWithJoinedTeamModel>(
          this as ChallengeWithJoinedTeamModel, _$identity);

  /// Serializes this ChallengeWithJoinedTeamModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeWithJoinedTeamModel &&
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
    return 'ChallengeWithJoinedTeamModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class $ChallengeWithJoinedTeamModelCopyWith<$Res> {
  factory $ChallengeWithJoinedTeamModelCopyWith(
          ChallengeWithJoinedTeamModel value,
          $Res Function(ChallengeWithJoinedTeamModel) _then) =
      _$ChallengeWithJoinedTeamModelCopyWithImpl;
  @useResult
  $Res call({ChallengeWithJoinedTeam apiModel, String imageUrl});
}

/// @nodoc
class _$ChallengeWithJoinedTeamModelCopyWithImpl<$Res>
    implements $ChallengeWithJoinedTeamModelCopyWith<$Res> {
  _$ChallengeWithJoinedTeamModelCopyWithImpl(this._self, this._then);

  final ChallengeWithJoinedTeamModel _self;
  final $Res Function(ChallengeWithJoinedTeamModel) _then;

  /// Create a copy of ChallengeWithJoinedTeamModel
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
              as ChallengeWithJoinedTeam,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeWithJoinedTeamModel implements ChallengeWithJoinedTeamModel {
  const _ChallengeWithJoinedTeamModel(
      {required this.apiModel, required this.imageUrl});
  factory _ChallengeWithJoinedTeamModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeWithJoinedTeamModelFromJson(json);

  @override
  final ChallengeWithJoinedTeam apiModel;
  @override
  final String imageUrl;

  /// Create a copy of ChallengeWithJoinedTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeWithJoinedTeamModelCopyWith<_ChallengeWithJoinedTeamModel>
      get copyWith => __$ChallengeWithJoinedTeamModelCopyWithImpl<
          _ChallengeWithJoinedTeamModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeWithJoinedTeamModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeWithJoinedTeamModel &&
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
    return 'ChallengeWithJoinedTeamModel(apiModel: $apiModel, imageUrl: $imageUrl)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeWithJoinedTeamModelCopyWith<$Res>
    implements $ChallengeWithJoinedTeamModelCopyWith<$Res> {
  factory _$ChallengeWithJoinedTeamModelCopyWith(
          _ChallengeWithJoinedTeamModel value,
          $Res Function(_ChallengeWithJoinedTeamModel) _then) =
      __$ChallengeWithJoinedTeamModelCopyWithImpl;
  @override
  @useResult
  $Res call({ChallengeWithJoinedTeam apiModel, String imageUrl});
}

/// @nodoc
class __$ChallengeWithJoinedTeamModelCopyWithImpl<$Res>
    implements _$ChallengeWithJoinedTeamModelCopyWith<$Res> {
  __$ChallengeWithJoinedTeamModelCopyWithImpl(this._self, this._then);

  final _ChallengeWithJoinedTeamModel _self;
  final $Res Function(_ChallengeWithJoinedTeamModel) _then;

  /// Create a copy of ChallengeWithJoinedTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
    Object? imageUrl = null,
  }) {
    return _then(_ChallengeWithJoinedTeamModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ChallengeWithJoinedTeam,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ChallengeLeaderboardModel {
  ChallengeTeamProgressPublicView get apiModel;

  /// Create a copy of ChallengeLeaderboardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeLeaderboardModelCopyWith<ChallengeLeaderboardModel> get copyWith =>
      _$ChallengeLeaderboardModelCopyWithImpl<ChallengeLeaderboardModel>(
          this as ChallengeLeaderboardModel, _$identity);

  /// Serializes this ChallengeLeaderboardModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeLeaderboardModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeLeaderboardModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $ChallengeLeaderboardModelCopyWith<$Res> {
  factory $ChallengeLeaderboardModelCopyWith(ChallengeLeaderboardModel value,
          $Res Function(ChallengeLeaderboardModel) _then) =
      _$ChallengeLeaderboardModelCopyWithImpl;
  @useResult
  $Res call({ChallengeTeamProgressPublicView apiModel});
}

/// @nodoc
class _$ChallengeLeaderboardModelCopyWithImpl<$Res>
    implements $ChallengeLeaderboardModelCopyWith<$Res> {
  _$ChallengeLeaderboardModelCopyWithImpl(this._self, this._then);

  final ChallengeLeaderboardModel _self;
  final $Res Function(ChallengeLeaderboardModel) _then;

  /// Create a copy of ChallengeLeaderboardModel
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
              as ChallengeTeamProgressPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeLeaderboardModel implements ChallengeLeaderboardModel {
  const _ChallengeLeaderboardModel({required this.apiModel});
  factory _ChallengeLeaderboardModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeLeaderboardModelFromJson(json);

  @override
  final ChallengeTeamProgressPublicView apiModel;

  /// Create a copy of ChallengeLeaderboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeLeaderboardModelCopyWith<_ChallengeLeaderboardModel>
      get copyWith =>
          __$ChallengeLeaderboardModelCopyWithImpl<_ChallengeLeaderboardModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeLeaderboardModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeLeaderboardModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeLeaderboardModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeLeaderboardModelCopyWith<$Res>
    implements $ChallengeLeaderboardModelCopyWith<$Res> {
  factory _$ChallengeLeaderboardModelCopyWith(_ChallengeLeaderboardModel value,
          $Res Function(_ChallengeLeaderboardModel) _then) =
      __$ChallengeLeaderboardModelCopyWithImpl;
  @override
  @useResult
  $Res call({ChallengeTeamProgressPublicView apiModel});
}

/// @nodoc
class __$ChallengeLeaderboardModelCopyWithImpl<$Res>
    implements _$ChallengeLeaderboardModelCopyWith<$Res> {
  __$ChallengeLeaderboardModelCopyWithImpl(this._self, this._then);

  final _ChallengeLeaderboardModel _self;
  final $Res Function(_ChallengeLeaderboardModel) _then;

  /// Create a copy of ChallengeLeaderboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_ChallengeLeaderboardModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ChallengeTeamProgressPublicView,
    ));
  }
}

/// @nodoc
mixin _$ChallengeClaimRewardResponseModel {
  RewardTier get apiModel;

  /// Create a copy of ChallengeClaimRewardResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeClaimRewardResponseModelCopyWith<ChallengeClaimRewardResponseModel>
      get copyWith => _$ChallengeClaimRewardResponseModelCopyWithImpl<
              ChallengeClaimRewardResponseModel>(
          this as ChallengeClaimRewardResponseModel, _$identity);

  /// Serializes this ChallengeClaimRewardResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeClaimRewardResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeClaimRewardResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $ChallengeClaimRewardResponseModelCopyWith<$Res> {
  factory $ChallengeClaimRewardResponseModelCopyWith(
          ChallengeClaimRewardResponseModel value,
          $Res Function(ChallengeClaimRewardResponseModel) _then) =
      _$ChallengeClaimRewardResponseModelCopyWithImpl;
  @useResult
  $Res call({RewardTier apiModel});
}

/// @nodoc
class _$ChallengeClaimRewardResponseModelCopyWithImpl<$Res>
    implements $ChallengeClaimRewardResponseModelCopyWith<$Res> {
  _$ChallengeClaimRewardResponseModelCopyWithImpl(this._self, this._then);

  final ChallengeClaimRewardResponseModel _self;
  final $Res Function(ChallengeClaimRewardResponseModel) _then;

  /// Create a copy of ChallengeClaimRewardResponseModel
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
              as RewardTier,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeClaimRewardResponseModel
    implements ChallengeClaimRewardResponseModel {
  const _ChallengeClaimRewardResponseModel({required this.apiModel});
  factory _ChallengeClaimRewardResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$ChallengeClaimRewardResponseModelFromJson(json);

  @override
  final RewardTier apiModel;

  /// Create a copy of ChallengeClaimRewardResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeClaimRewardResponseModelCopyWith<
          _ChallengeClaimRewardResponseModel>
      get copyWith => __$ChallengeClaimRewardResponseModelCopyWithImpl<
          _ChallengeClaimRewardResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeClaimRewardResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeClaimRewardResponseModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeClaimRewardResponseModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeClaimRewardResponseModelCopyWith<$Res>
    implements $ChallengeClaimRewardResponseModelCopyWith<$Res> {
  factory _$ChallengeClaimRewardResponseModelCopyWith(
          _ChallengeClaimRewardResponseModel value,
          $Res Function(_ChallengeClaimRewardResponseModel) _then) =
      __$ChallengeClaimRewardResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call({RewardTier apiModel});
}

/// @nodoc
class __$ChallengeClaimRewardResponseModelCopyWithImpl<$Res>
    implements _$ChallengeClaimRewardResponseModelCopyWith<$Res> {
  __$ChallengeClaimRewardResponseModelCopyWithImpl(this._self, this._then);

  final _ChallengeClaimRewardResponseModel _self;
  final $Res Function(_ChallengeClaimRewardResponseModel) _then;

  /// Create a copy of ChallengeClaimRewardResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_ChallengeClaimRewardResponseModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as RewardTier,
    ));
  }
}

/// @nodoc
mixin _$ChallengeTeamModel {
  ChallengeTeamPublicView get apiModel;

  /// Create a copy of ChallengeTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeTeamModelCopyWith<ChallengeTeamModel> get copyWith =>
      _$ChallengeTeamModelCopyWithImpl<ChallengeTeamModel>(
          this as ChallengeTeamModel, _$identity);

  /// Serializes this ChallengeTeamModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeTeamModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeTeamModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $ChallengeTeamModelCopyWith<$Res> {
  factory $ChallengeTeamModelCopyWith(
          ChallengeTeamModel value, $Res Function(ChallengeTeamModel) _then) =
      _$ChallengeTeamModelCopyWithImpl;
  @useResult
  $Res call({ChallengeTeamPublicView apiModel});
}

/// @nodoc
class _$ChallengeTeamModelCopyWithImpl<$Res>
    implements $ChallengeTeamModelCopyWith<$Res> {
  _$ChallengeTeamModelCopyWithImpl(this._self, this._then);

  final ChallengeTeamModel _self;
  final $Res Function(ChallengeTeamModel) _then;

  /// Create a copy of ChallengeTeamModel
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
              as ChallengeTeamPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeTeamModel implements ChallengeTeamModel {
  const _ChallengeTeamModel({required this.apiModel});
  factory _ChallengeTeamModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamModelFromJson(json);

  @override
  final ChallengeTeamPublicView apiModel;

  /// Create a copy of ChallengeTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeTeamModelCopyWith<_ChallengeTeamModel> get copyWith =>
      __$ChallengeTeamModelCopyWithImpl<_ChallengeTeamModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeTeamModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeTeamModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'ChallengeTeamModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeTeamModelCopyWith<$Res>
    implements $ChallengeTeamModelCopyWith<$Res> {
  factory _$ChallengeTeamModelCopyWith(
          _ChallengeTeamModel value, $Res Function(_ChallengeTeamModel) _then) =
      __$ChallengeTeamModelCopyWithImpl;
  @override
  @useResult
  $Res call({ChallengeTeamPublicView apiModel});
}

/// @nodoc
class __$ChallengeTeamModelCopyWithImpl<$Res>
    implements _$ChallengeTeamModelCopyWith<$Res> {
  __$ChallengeTeamModelCopyWithImpl(this._self, this._then);

  final _ChallengeTeamModel _self;
  final $Res Function(_ChallengeTeamModel) _then;

  /// Create a copy of ChallengeTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_ChallengeTeamModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as ChallengeTeamPublicView,
    ));
  }
}

/// @nodoc
mixin _$MyChallengeProgressSummaryModel {
  UserChallengeSummary get apiModel;

  /// Create a copy of MyChallengeProgressSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MyChallengeProgressSummaryModelCopyWith<MyChallengeProgressSummaryModel>
      get copyWith => _$MyChallengeProgressSummaryModelCopyWithImpl<
              MyChallengeProgressSummaryModel>(
          this as MyChallengeProgressSummaryModel, _$identity);

  /// Serializes this MyChallengeProgressSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MyChallengeProgressSummaryModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'MyChallengeProgressSummaryModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $MyChallengeProgressSummaryModelCopyWith<$Res> {
  factory $MyChallengeProgressSummaryModelCopyWith(
          MyChallengeProgressSummaryModel value,
          $Res Function(MyChallengeProgressSummaryModel) _then) =
      _$MyChallengeProgressSummaryModelCopyWithImpl;
  @useResult
  $Res call({UserChallengeSummary apiModel});
}

/// @nodoc
class _$MyChallengeProgressSummaryModelCopyWithImpl<$Res>
    implements $MyChallengeProgressSummaryModelCopyWith<$Res> {
  _$MyChallengeProgressSummaryModelCopyWithImpl(this._self, this._then);

  final MyChallengeProgressSummaryModel _self;
  final $Res Function(MyChallengeProgressSummaryModel) _then;

  /// Create a copy of MyChallengeProgressSummaryModel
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
              as UserChallengeSummary,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MyChallengeProgressSummaryModel
    implements MyChallengeProgressSummaryModel {
  const _MyChallengeProgressSummaryModel({required this.apiModel});
  factory _MyChallengeProgressSummaryModel.fromJson(
          Map<String, dynamic> json) =>
      _$MyChallengeProgressSummaryModelFromJson(json);

  @override
  final UserChallengeSummary apiModel;

  /// Create a copy of MyChallengeProgressSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MyChallengeProgressSummaryModelCopyWith<_MyChallengeProgressSummaryModel>
      get copyWith => __$MyChallengeProgressSummaryModelCopyWithImpl<
          _MyChallengeProgressSummaryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MyChallengeProgressSummaryModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MyChallengeProgressSummaryModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'MyChallengeProgressSummaryModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$MyChallengeProgressSummaryModelCopyWith<$Res>
    implements $MyChallengeProgressSummaryModelCopyWith<$Res> {
  factory _$MyChallengeProgressSummaryModelCopyWith(
          _MyChallengeProgressSummaryModel value,
          $Res Function(_MyChallengeProgressSummaryModel) _then) =
      __$MyChallengeProgressSummaryModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserChallengeSummary apiModel});
}

/// @nodoc
class __$MyChallengeProgressSummaryModelCopyWithImpl<$Res>
    implements _$MyChallengeProgressSummaryModelCopyWith<$Res> {
  __$MyChallengeProgressSummaryModelCopyWithImpl(this._self, this._then);

  final _MyChallengeProgressSummaryModel _self;
  final $Res Function(_MyChallengeProgressSummaryModel) _then;

  /// Create a copy of MyChallengeProgressSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_MyChallengeProgressSummaryModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as UserChallengeSummary,
    ));
  }
}

// dart format on
