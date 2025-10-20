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
  LeaderboardTeamModel get team;
  @JsonKey(name: 'total_steps')
  int get totalSteps;
  @JsonKey(name: 'member_progresses')
  List<LeaderboardMemberProgressModel> get memberProgresses;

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
            (identical(other.team, team) || other.team == team) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            const DeepCollectionEquality()
                .equals(other.memberProgresses, memberProgresses));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, team, totalSteps,
      const DeepCollectionEquality().hash(memberProgresses));

  @override
  String toString() {
    return 'ChallengeLeaderboardModel(team: $team, totalSteps: $totalSteps, memberProgresses: $memberProgresses)';
  }
}

/// @nodoc
abstract mixin class $ChallengeLeaderboardModelCopyWith<$Res> {
  factory $ChallengeLeaderboardModelCopyWith(ChallengeLeaderboardModel value,
          $Res Function(ChallengeLeaderboardModel) _then) =
      _$ChallengeLeaderboardModelCopyWithImpl;
  @useResult
  $Res call(
      {LeaderboardTeamModel team,
      @JsonKey(name: 'total_steps') int totalSteps,
      @JsonKey(name: 'member_progresses')
      List<LeaderboardMemberProgressModel> memberProgresses});

  $LeaderboardTeamModelCopyWith<$Res> get team;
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
    Object? team = null,
    Object? totalSteps = null,
    Object? memberProgresses = null,
  }) {
    return _then(_self.copyWith(
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as LeaderboardTeamModel,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      memberProgresses: null == memberProgresses
          ? _self.memberProgresses
          : memberProgresses // ignore: cast_nullable_to_non_nullable
              as List<LeaderboardMemberProgressModel>,
    ));
  }

  /// Create a copy of ChallengeLeaderboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LeaderboardTeamModelCopyWith<$Res> get team {
    return $LeaderboardTeamModelCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeLeaderboardModel implements ChallengeLeaderboardModel {
  const _ChallengeLeaderboardModel(
      {required this.team,
      @JsonKey(name: 'total_steps') required this.totalSteps,
      @JsonKey(name: 'member_progresses')
      required final List<LeaderboardMemberProgressModel> memberProgresses})
      : _memberProgresses = memberProgresses;
  factory _ChallengeLeaderboardModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeLeaderboardModelFromJson(json);

  @override
  final LeaderboardTeamModel team;
  @override
  @JsonKey(name: 'total_steps')
  final int totalSteps;
  final List<LeaderboardMemberProgressModel> _memberProgresses;
  @override
  @JsonKey(name: 'member_progresses')
  List<LeaderboardMemberProgressModel> get memberProgresses {
    if (_memberProgresses is EqualUnmodifiableListView)
      return _memberProgresses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memberProgresses);
  }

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
            (identical(other.team, team) || other.team == team) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            const DeepCollectionEquality()
                .equals(other._memberProgresses, _memberProgresses));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, team, totalSteps,
      const DeepCollectionEquality().hash(_memberProgresses));

  @override
  String toString() {
    return 'ChallengeLeaderboardModel(team: $team, totalSteps: $totalSteps, memberProgresses: $memberProgresses)';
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
  $Res call(
      {LeaderboardTeamModel team,
      @JsonKey(name: 'total_steps') int totalSteps,
      @JsonKey(name: 'member_progresses')
      List<LeaderboardMemberProgressModel> memberProgresses});

  @override
  $LeaderboardTeamModelCopyWith<$Res> get team;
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
    Object? team = null,
    Object? totalSteps = null,
    Object? memberProgresses = null,
  }) {
    return _then(_ChallengeLeaderboardModel(
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as LeaderboardTeamModel,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      memberProgresses: null == memberProgresses
          ? _self._memberProgresses
          : memberProgresses // ignore: cast_nullable_to_non_nullable
              as List<LeaderboardMemberProgressModel>,
    ));
  }

  /// Create a copy of ChallengeLeaderboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LeaderboardTeamModelCopyWith<$Res> get team {
    return $LeaderboardTeamModelCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }
}

/// @nodoc
mixin _$LeaderboardTeamModel {
  String get id;
  String get name;

  /// Create a copy of LeaderboardTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LeaderboardTeamModelCopyWith<LeaderboardTeamModel> get copyWith =>
      _$LeaderboardTeamModelCopyWithImpl<LeaderboardTeamModel>(
          this as LeaderboardTeamModel, _$identity);

  /// Serializes this LeaderboardTeamModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LeaderboardTeamModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() {
    return 'LeaderboardTeamModel(id: $id, name: $name)';
  }
}

/// @nodoc
abstract mixin class $LeaderboardTeamModelCopyWith<$Res> {
  factory $LeaderboardTeamModelCopyWith(LeaderboardTeamModel value,
          $Res Function(LeaderboardTeamModel) _then) =
      _$LeaderboardTeamModelCopyWithImpl;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$LeaderboardTeamModelCopyWithImpl<$Res>
    implements $LeaderboardTeamModelCopyWith<$Res> {
  _$LeaderboardTeamModelCopyWithImpl(this._self, this._then);

  final LeaderboardTeamModel _self;
  final $Res Function(LeaderboardTeamModel) _then;

  /// Create a copy of LeaderboardTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _LeaderboardTeamModel implements LeaderboardTeamModel {
  const _LeaderboardTeamModel({required this.id, required this.name});
  factory _LeaderboardTeamModel.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardTeamModelFromJson(json);

  @override
  final String id;
  @override
  final String name;

  /// Create a copy of LeaderboardTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LeaderboardTeamModelCopyWith<_LeaderboardTeamModel> get copyWith =>
      __$LeaderboardTeamModelCopyWithImpl<_LeaderboardTeamModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LeaderboardTeamModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LeaderboardTeamModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() {
    return 'LeaderboardTeamModel(id: $id, name: $name)';
  }
}

/// @nodoc
abstract mixin class _$LeaderboardTeamModelCopyWith<$Res>
    implements $LeaderboardTeamModelCopyWith<$Res> {
  factory _$LeaderboardTeamModelCopyWith(_LeaderboardTeamModel value,
          $Res Function(_LeaderboardTeamModel) _then) =
      __$LeaderboardTeamModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$LeaderboardTeamModelCopyWithImpl<$Res>
    implements _$LeaderboardTeamModelCopyWith<$Res> {
  __$LeaderboardTeamModelCopyWithImpl(this._self, this._then);

  final _LeaderboardTeamModel _self;
  final $Res Function(_LeaderboardTeamModel) _then;

  /// Create a copy of LeaderboardTeamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_LeaderboardTeamModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$LeaderboardMemberProgressModel {
  MemberProgressUserModel get user;
  @JsonKey(name: 'total_steps')
  int get totalSteps;

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LeaderboardMemberProgressModelCopyWith<LeaderboardMemberProgressModel>
      get copyWith => _$LeaderboardMemberProgressModelCopyWithImpl<
              LeaderboardMemberProgressModel>(
          this as LeaderboardMemberProgressModel, _$identity);

  /// Serializes this LeaderboardMemberProgressModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LeaderboardMemberProgressModel &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, totalSteps);

  @override
  String toString() {
    return 'LeaderboardMemberProgressModel(user: $user, totalSteps: $totalSteps)';
  }
}

/// @nodoc
abstract mixin class $LeaderboardMemberProgressModelCopyWith<$Res> {
  factory $LeaderboardMemberProgressModelCopyWith(
          LeaderboardMemberProgressModel value,
          $Res Function(LeaderboardMemberProgressModel) _then) =
      _$LeaderboardMemberProgressModelCopyWithImpl;
  @useResult
  $Res call(
      {MemberProgressUserModel user,
      @JsonKey(name: 'total_steps') int totalSteps});

  $MemberProgressUserModelCopyWith<$Res> get user;
}

/// @nodoc
class _$LeaderboardMemberProgressModelCopyWithImpl<$Res>
    implements $LeaderboardMemberProgressModelCopyWith<$Res> {
  _$LeaderboardMemberProgressModelCopyWithImpl(this._self, this._then);

  final LeaderboardMemberProgressModel _self;
  final $Res Function(LeaderboardMemberProgressModel) _then;

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? totalSteps = null,
  }) {
    return _then(_self.copyWith(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as MemberProgressUserModel,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberProgressUserModelCopyWith<$Res> get user {
    return $MemberProgressUserModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _LeaderboardMemberProgressModel
    implements LeaderboardMemberProgressModel {
  const _LeaderboardMemberProgressModel(
      {required this.user,
      @JsonKey(name: 'total_steps') required this.totalSteps});
  factory _LeaderboardMemberProgressModel.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardMemberProgressModelFromJson(json);

  @override
  final MemberProgressUserModel user;
  @override
  @JsonKey(name: 'total_steps')
  final int totalSteps;

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LeaderboardMemberProgressModelCopyWith<_LeaderboardMemberProgressModel>
      get copyWith => __$LeaderboardMemberProgressModelCopyWithImpl<
          _LeaderboardMemberProgressModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LeaderboardMemberProgressModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LeaderboardMemberProgressModel &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, totalSteps);

  @override
  String toString() {
    return 'LeaderboardMemberProgressModel(user: $user, totalSteps: $totalSteps)';
  }
}

/// @nodoc
abstract mixin class _$LeaderboardMemberProgressModelCopyWith<$Res>
    implements $LeaderboardMemberProgressModelCopyWith<$Res> {
  factory _$LeaderboardMemberProgressModelCopyWith(
          _LeaderboardMemberProgressModel value,
          $Res Function(_LeaderboardMemberProgressModel) _then) =
      __$LeaderboardMemberProgressModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {MemberProgressUserModel user,
      @JsonKey(name: 'total_steps') int totalSteps});

  @override
  $MemberProgressUserModelCopyWith<$Res> get user;
}

/// @nodoc
class __$LeaderboardMemberProgressModelCopyWithImpl<$Res>
    implements _$LeaderboardMemberProgressModelCopyWith<$Res> {
  __$LeaderboardMemberProgressModelCopyWithImpl(this._self, this._then);

  final _LeaderboardMemberProgressModel _self;
  final $Res Function(_LeaderboardMemberProgressModel) _then;

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = null,
    Object? totalSteps = null,
  }) {
    return _then(_LeaderboardMemberProgressModel(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as MemberProgressUserModel,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of LeaderboardMemberProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberProgressUserModelCopyWith<$Res> get user {
    return $MemberProgressUserModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$MemberProgressUserModel {
  String get username;

  /// Create a copy of MemberProgressUserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberProgressUserModelCopyWith<MemberProgressUserModel> get copyWith =>
      _$MemberProgressUserModelCopyWithImpl<MemberProgressUserModel>(
          this as MemberProgressUserModel, _$identity);

  /// Serializes this MemberProgressUserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberProgressUserModel &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username);

  @override
  String toString() {
    return 'MemberProgressUserModel(username: $username)';
  }
}

/// @nodoc
abstract mixin class $MemberProgressUserModelCopyWith<$Res> {
  factory $MemberProgressUserModelCopyWith(MemberProgressUserModel value,
          $Res Function(MemberProgressUserModel) _then) =
      _$MemberProgressUserModelCopyWithImpl;
  @useResult
  $Res call({String username});
}

/// @nodoc
class _$MemberProgressUserModelCopyWithImpl<$Res>
    implements $MemberProgressUserModelCopyWith<$Res> {
  _$MemberProgressUserModelCopyWithImpl(this._self, this._then);

  final MemberProgressUserModel _self;
  final $Res Function(MemberProgressUserModel) _then;

  /// Create a copy of MemberProgressUserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
  }) {
    return _then(_self.copyWith(
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MemberProgressUserModel implements MemberProgressUserModel {
  const _MemberProgressUserModel({required this.username});
  factory _MemberProgressUserModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProgressUserModelFromJson(json);

  @override
  final String username;

  /// Create a copy of MemberProgressUserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MemberProgressUserModelCopyWith<_MemberProgressUserModel> get copyWith =>
      __$MemberProgressUserModelCopyWithImpl<_MemberProgressUserModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MemberProgressUserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MemberProgressUserModel &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username);

  @override
  String toString() {
    return 'MemberProgressUserModel(username: $username)';
  }
}

/// @nodoc
abstract mixin class _$MemberProgressUserModelCopyWith<$Res>
    implements $MemberProgressUserModelCopyWith<$Res> {
  factory _$MemberProgressUserModelCopyWith(_MemberProgressUserModel value,
          $Res Function(_MemberProgressUserModel) _then) =
      __$MemberProgressUserModelCopyWithImpl;
  @override
  @useResult
  $Res call({String username});
}

/// @nodoc
class __$MemberProgressUserModelCopyWithImpl<$Res>
    implements _$MemberProgressUserModelCopyWith<$Res> {
  __$MemberProgressUserModelCopyWithImpl(this._self, this._then);

  final _MemberProgressUserModel _self;
  final $Res Function(_MemberProgressUserModel) _then;

  /// Create a copy of MemberProgressUserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? username = null,
  }) {
    return _then(_MemberProgressUserModel(
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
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
mixin _$UserChallengeProgressModel {
  UserChallengeProgressPublicView get apiModel;

  /// Create a copy of UserChallengeProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserChallengeProgressModelCopyWith<UserChallengeProgressModel>
      get copyWith =>
          _$UserChallengeProgressModelCopyWithImpl<UserChallengeProgressModel>(
              this as UserChallengeProgressModel, _$identity);

  /// Serializes this UserChallengeProgressModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserChallengeProgressModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'UserChallengeProgressModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class $UserChallengeProgressModelCopyWith<$Res> {
  factory $UserChallengeProgressModelCopyWith(UserChallengeProgressModel value,
          $Res Function(UserChallengeProgressModel) _then) =
      _$UserChallengeProgressModelCopyWithImpl;
  @useResult
  $Res call({UserChallengeProgressPublicView apiModel});
}

/// @nodoc
class _$UserChallengeProgressModelCopyWithImpl<$Res>
    implements $UserChallengeProgressModelCopyWith<$Res> {
  _$UserChallengeProgressModelCopyWithImpl(this._self, this._then);

  final UserChallengeProgressModel _self;
  final $Res Function(UserChallengeProgressModel) _then;

  /// Create a copy of UserChallengeProgressModel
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
              as UserChallengeProgressPublicView,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _UserChallengeProgressModel implements UserChallengeProgressModel {
  const _UserChallengeProgressModel({required this.apiModel});
  factory _UserChallengeProgressModel.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeProgressModelFromJson(json);

  @override
  final UserChallengeProgressPublicView apiModel;

  /// Create a copy of UserChallengeProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserChallengeProgressModelCopyWith<_UserChallengeProgressModel>
      get copyWith => __$UserChallengeProgressModelCopyWithImpl<
          _UserChallengeProgressModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserChallengeProgressModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserChallengeProgressModel &&
            (identical(other.apiModel, apiModel) ||
                other.apiModel == apiModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, apiModel);

  @override
  String toString() {
    return 'UserChallengeProgressModel(apiModel: $apiModel)';
  }
}

/// @nodoc
abstract mixin class _$UserChallengeProgressModelCopyWith<$Res>
    implements $UserChallengeProgressModelCopyWith<$Res> {
  factory _$UserChallengeProgressModelCopyWith(
          _UserChallengeProgressModel value,
          $Res Function(_UserChallengeProgressModel) _then) =
      __$UserChallengeProgressModelCopyWithImpl;
  @override
  @useResult
  $Res call({UserChallengeProgressPublicView apiModel});
}

/// @nodoc
class __$UserChallengeProgressModelCopyWithImpl<$Res>
    implements _$UserChallengeProgressModelCopyWith<$Res> {
  __$UserChallengeProgressModelCopyWithImpl(this._self, this._then);

  final _UserChallengeProgressModel _self;
  final $Res Function(_UserChallengeProgressModel) _then;

  /// Create a copy of UserChallengeProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? apiModel = null,
  }) {
    return _then(_UserChallengeProgressModel(
      apiModel: null == apiModel
          ? _self.apiModel
          : apiModel // ignore: cast_nullable_to_non_nullable
              as UserChallengeProgressPublicView,
    ));
  }
}

// dart format on
