// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geography_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeographyEntry {
  int get id;
  int get provinceCode;
  String get provinceNameEn;
  String get provinceNameTh;
  int get districtCode;
  String get districtNameEn;
  String get districtNameTh;
  int get subdistrictCode;
  String get subdistrictNameEn;
  String get subdistrictNameTh;
  int get postalCode;

  /// Create a copy of GeographyEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GeographyEntryCopyWith<GeographyEntry> get copyWith =>
      _$GeographyEntryCopyWithImpl<GeographyEntry>(
          this as GeographyEntry, _$identity);

  /// Serializes this GeographyEntry to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GeographyEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.provinceCode, provinceCode) ||
                other.provinceCode == provinceCode) &&
            (identical(other.provinceNameEn, provinceNameEn) ||
                other.provinceNameEn == provinceNameEn) &&
            (identical(other.provinceNameTh, provinceNameTh) ||
                other.provinceNameTh == provinceNameTh) &&
            (identical(other.districtCode, districtCode) ||
                other.districtCode == districtCode) &&
            (identical(other.districtNameEn, districtNameEn) ||
                other.districtNameEn == districtNameEn) &&
            (identical(other.districtNameTh, districtNameTh) ||
                other.districtNameTh == districtNameTh) &&
            (identical(other.subdistrictCode, subdistrictCode) ||
                other.subdistrictCode == subdistrictCode) &&
            (identical(other.subdistrictNameEn, subdistrictNameEn) ||
                other.subdistrictNameEn == subdistrictNameEn) &&
            (identical(other.subdistrictNameTh, subdistrictNameTh) ||
                other.subdistrictNameTh == subdistrictNameTh) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      provinceCode,
      provinceNameEn,
      provinceNameTh,
      districtCode,
      districtNameEn,
      districtNameTh,
      subdistrictCode,
      subdistrictNameEn,
      subdistrictNameTh,
      postalCode);

  @override
  String toString() {
    return 'GeographyEntry(id: $id, provinceCode: $provinceCode, provinceNameEn: $provinceNameEn, provinceNameTh: $provinceNameTh, districtCode: $districtCode, districtNameEn: $districtNameEn, districtNameTh: $districtNameTh, subdistrictCode: $subdistrictCode, subdistrictNameEn: $subdistrictNameEn, subdistrictNameTh: $subdistrictNameTh, postalCode: $postalCode)';
  }
}

/// @nodoc
abstract mixin class $GeographyEntryCopyWith<$Res> {
  factory $GeographyEntryCopyWith(
          GeographyEntry value, $Res Function(GeographyEntry) _then) =
      _$GeographyEntryCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int provinceCode,
      String provinceNameEn,
      String provinceNameTh,
      int districtCode,
      String districtNameEn,
      String districtNameTh,
      int subdistrictCode,
      String subdistrictNameEn,
      String subdistrictNameTh,
      int postalCode});
}

/// @nodoc
class _$GeographyEntryCopyWithImpl<$Res>
    implements $GeographyEntryCopyWith<$Res> {
  _$GeographyEntryCopyWithImpl(this._self, this._then);

  final GeographyEntry _self;
  final $Res Function(GeographyEntry) _then;

  /// Create a copy of GeographyEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? provinceCode = null,
    Object? provinceNameEn = null,
    Object? provinceNameTh = null,
    Object? districtCode = null,
    Object? districtNameEn = null,
    Object? districtNameTh = null,
    Object? subdistrictCode = null,
    Object? subdistrictNameEn = null,
    Object? subdistrictNameTh = null,
    Object? postalCode = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      provinceCode: null == provinceCode
          ? _self.provinceCode
          : provinceCode // ignore: cast_nullable_to_non_nullable
              as int,
      provinceNameEn: null == provinceNameEn
          ? _self.provinceNameEn
          : provinceNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      provinceNameTh: null == provinceNameTh
          ? _self.provinceNameTh
          : provinceNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      districtCode: null == districtCode
          ? _self.districtCode
          : districtCode // ignore: cast_nullable_to_non_nullable
              as int,
      districtNameEn: null == districtNameEn
          ? _self.districtNameEn
          : districtNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      districtNameTh: null == districtNameTh
          ? _self.districtNameTh
          : districtNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      subdistrictCode: null == subdistrictCode
          ? _self.subdistrictCode
          : subdistrictCode // ignore: cast_nullable_to_non_nullable
              as int,
      subdistrictNameEn: null == subdistrictNameEn
          ? _self.subdistrictNameEn
          : subdistrictNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      subdistrictNameTh: null == subdistrictNameTh
          ? _self.subdistrictNameTh
          : subdistrictNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: null == postalCode
          ? _self.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _GeographyEntry implements GeographyEntry {
  const _GeographyEntry(
      {required this.id,
      required this.provinceCode,
      required this.provinceNameEn,
      required this.provinceNameTh,
      required this.districtCode,
      required this.districtNameEn,
      required this.districtNameTh,
      required this.subdistrictCode,
      required this.subdistrictNameEn,
      required this.subdistrictNameTh,
      required this.postalCode});
  factory _GeographyEntry.fromJson(Map<String, dynamic> json) =>
      _$GeographyEntryFromJson(json);

  @override
  final int id;
  @override
  final int provinceCode;
  @override
  final String provinceNameEn;
  @override
  final String provinceNameTh;
  @override
  final int districtCode;
  @override
  final String districtNameEn;
  @override
  final String districtNameTh;
  @override
  final int subdistrictCode;
  @override
  final String subdistrictNameEn;
  @override
  final String subdistrictNameTh;
  @override
  final int postalCode;

  /// Create a copy of GeographyEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GeographyEntryCopyWith<_GeographyEntry> get copyWith =>
      __$GeographyEntryCopyWithImpl<_GeographyEntry>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GeographyEntryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GeographyEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.provinceCode, provinceCode) ||
                other.provinceCode == provinceCode) &&
            (identical(other.provinceNameEn, provinceNameEn) ||
                other.provinceNameEn == provinceNameEn) &&
            (identical(other.provinceNameTh, provinceNameTh) ||
                other.provinceNameTh == provinceNameTh) &&
            (identical(other.districtCode, districtCode) ||
                other.districtCode == districtCode) &&
            (identical(other.districtNameEn, districtNameEn) ||
                other.districtNameEn == districtNameEn) &&
            (identical(other.districtNameTh, districtNameTh) ||
                other.districtNameTh == districtNameTh) &&
            (identical(other.subdistrictCode, subdistrictCode) ||
                other.subdistrictCode == subdistrictCode) &&
            (identical(other.subdistrictNameEn, subdistrictNameEn) ||
                other.subdistrictNameEn == subdistrictNameEn) &&
            (identical(other.subdistrictNameTh, subdistrictNameTh) ||
                other.subdistrictNameTh == subdistrictNameTh) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      provinceCode,
      provinceNameEn,
      provinceNameTh,
      districtCode,
      districtNameEn,
      districtNameTh,
      subdistrictCode,
      subdistrictNameEn,
      subdistrictNameTh,
      postalCode);

  @override
  String toString() {
    return 'GeographyEntry(id: $id, provinceCode: $provinceCode, provinceNameEn: $provinceNameEn, provinceNameTh: $provinceNameTh, districtCode: $districtCode, districtNameEn: $districtNameEn, districtNameTh: $districtNameTh, subdistrictCode: $subdistrictCode, subdistrictNameEn: $subdistrictNameEn, subdistrictNameTh: $subdistrictNameTh, postalCode: $postalCode)';
  }
}

/// @nodoc
abstract mixin class _$GeographyEntryCopyWith<$Res>
    implements $GeographyEntryCopyWith<$Res> {
  factory _$GeographyEntryCopyWith(
          _GeographyEntry value, $Res Function(_GeographyEntry) _then) =
      __$GeographyEntryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int provinceCode,
      String provinceNameEn,
      String provinceNameTh,
      int districtCode,
      String districtNameEn,
      String districtNameTh,
      int subdistrictCode,
      String subdistrictNameEn,
      String subdistrictNameTh,
      int postalCode});
}

/// @nodoc
class __$GeographyEntryCopyWithImpl<$Res>
    implements _$GeographyEntryCopyWith<$Res> {
  __$GeographyEntryCopyWithImpl(this._self, this._then);

  final _GeographyEntry _self;
  final $Res Function(_GeographyEntry) _then;

  /// Create a copy of GeographyEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? provinceCode = null,
    Object? provinceNameEn = null,
    Object? provinceNameTh = null,
    Object? districtCode = null,
    Object? districtNameEn = null,
    Object? districtNameTh = null,
    Object? subdistrictCode = null,
    Object? subdistrictNameEn = null,
    Object? subdistrictNameTh = null,
    Object? postalCode = null,
  }) {
    return _then(_GeographyEntry(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      provinceCode: null == provinceCode
          ? _self.provinceCode
          : provinceCode // ignore: cast_nullable_to_non_nullable
              as int,
      provinceNameEn: null == provinceNameEn
          ? _self.provinceNameEn
          : provinceNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      provinceNameTh: null == provinceNameTh
          ? _self.provinceNameTh
          : provinceNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      districtCode: null == districtCode
          ? _self.districtCode
          : districtCode // ignore: cast_nullable_to_non_nullable
              as int,
      districtNameEn: null == districtNameEn
          ? _self.districtNameEn
          : districtNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      districtNameTh: null == districtNameTh
          ? _self.districtNameTh
          : districtNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      subdistrictCode: null == subdistrictCode
          ? _self.subdistrictCode
          : subdistrictCode // ignore: cast_nullable_to_non_nullable
              as int,
      subdistrictNameEn: null == subdistrictNameEn
          ? _self.subdistrictNameEn
          : subdistrictNameEn // ignore: cast_nullable_to_non_nullable
              as String,
      subdistrictNameTh: null == subdistrictNameTh
          ? _self.subdistrictNameTh
          : subdistrictNameTh // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: null == postalCode
          ? _self.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
