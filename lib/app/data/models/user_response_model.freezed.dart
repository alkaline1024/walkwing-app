// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserResponseModel {
  @JsonKey(name: 'username')
  String get username;
  @JsonKey(name: 'first_name')
  String get firstName;
  @JsonKey(name: 'last_name')
  String get lastName;
  @JsonKey(name: 'is_active')
  bool get isActive;
  @JsonKey(name: 'id')
  String get id;
  @JsonKey(name: 'created_date')
  DateTime get createdDate;
  @JsonKey(name: 'updated_date')
  DateTime get updatedDate;
  @JsonKey(name: 'address')
  Address get address;
  @JsonKey(name: 'phone')
  String get phone;
  @JsonKey(name: 'country_code')
  String get countryCode;
  @JsonKey(name: 'email')
  String get email;
  @JsonKey(name: 'gender')
  String get gender;
  @JsonKey(name: 'birthdate')
  DateTime get birthdate;
  @JsonKey(name: 'is_completed_signup')
  bool get isCompletedSignup;
  @JsonKey(name: 'is_verify')
  bool get isVerify;
  @JsonKey(name: 'last_login_date')
  DateTime get lastLoginDate;
  @JsonKey(name: 'wallet')
  String get wallet;
  @JsonKey(name: 'health_tracker')
  String get healthTracker;
  @JsonKey(name: 'user_setting')
  UserSetting? get userSetting;

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserResponseModelCopyWith<UserResponseModel> get copyWith =>
      _$UserResponseModelCopyWithImpl<UserResponseModel>(
          this as UserResponseModel, _$identity);

  /// Serializes this UserResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserResponseModel &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.birthdate, birthdate) ||
                other.birthdate == birthdate) &&
            (identical(other.isCompletedSignup, isCompletedSignup) ||
                other.isCompletedSignup == isCompletedSignup) &&
            (identical(other.isVerify, isVerify) ||
                other.isVerify == isVerify) &&
            (identical(other.lastLoginDate, lastLoginDate) ||
                other.lastLoginDate == lastLoginDate) &&
            (identical(other.wallet, wallet) || other.wallet == wallet) &&
            (identical(other.healthTracker, healthTracker) ||
                other.healthTracker == healthTracker) &&
            (identical(other.userSetting, userSetting) ||
                other.userSetting == userSetting));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        username,
        firstName,
        lastName,
        isActive,
        id,
        createdDate,
        updatedDate,
        address,
        phone,
        countryCode,
        email,
        gender,
        birthdate,
        isCompletedSignup,
        isVerify,
        lastLoginDate,
        wallet,
        healthTracker,
        userSetting
      ]);

  @override
  String toString() {
    return 'UserResponseModel(username: $username, firstName: $firstName, lastName: $lastName, isActive: $isActive, id: $id, createdDate: $createdDate, updatedDate: $updatedDate, address: $address, phone: $phone, countryCode: $countryCode, email: $email, gender: $gender, birthdate: $birthdate, isCompletedSignup: $isCompletedSignup, isVerify: $isVerify, lastLoginDate: $lastLoginDate, wallet: $wallet, healthTracker: $healthTracker, userSetting: $userSetting)';
  }
}

/// @nodoc
abstract mixin class $UserResponseModelCopyWith<$Res> {
  factory $UserResponseModelCopyWith(
          UserResponseModel value, $Res Function(UserResponseModel) _then) =
      _$UserResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'username') String username,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'id') String id,
      @JsonKey(name: 'created_date') DateTime createdDate,
      @JsonKey(name: 'updated_date') DateTime updatedDate,
      @JsonKey(name: 'address') Address address,
      @JsonKey(name: 'phone') String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'gender') String gender,
      @JsonKey(name: 'birthdate') DateTime birthdate,
      @JsonKey(name: 'is_completed_signup') bool isCompletedSignup,
      @JsonKey(name: 'is_verify') bool isVerify,
      @JsonKey(name: 'last_login_date') DateTime lastLoginDate,
      @JsonKey(name: 'wallet') String wallet,
      @JsonKey(name: 'health_tracker') String healthTracker,
      @JsonKey(name: 'user_setting') UserSetting? userSetting});

  $AddressCopyWith<$Res> get address;
  $UserSettingCopyWith<$Res>? get userSetting;
}

/// @nodoc
class _$UserResponseModelCopyWithImpl<$Res>
    implements $UserResponseModelCopyWith<$Res> {
  _$UserResponseModelCopyWithImpl(this._self, this._then);

  final UserResponseModel _self;
  final $Res Function(UserResponseModel) _then;

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? isActive = null,
    Object? id = null,
    Object? createdDate = null,
    Object? updatedDate = null,
    Object? address = null,
    Object? phone = null,
    Object? countryCode = null,
    Object? email = null,
    Object? gender = null,
    Object? birthdate = null,
    Object? isCompletedSignup = null,
    Object? isVerify = null,
    Object? lastLoginDate = null,
    Object? wallet = null,
    Object? healthTracker = null,
    Object? userSetting = freezed,
  }) {
    return _then(_self.copyWith(
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as Address,
      phone: null == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _self.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      birthdate: null == birthdate
          ? _self.birthdate
          : birthdate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isCompletedSignup: null == isCompletedSignup
          ? _self.isCompletedSignup
          : isCompletedSignup // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerify: null == isVerify
          ? _self.isVerify
          : isVerify // ignore: cast_nullable_to_non_nullable
              as bool,
      lastLoginDate: null == lastLoginDate
          ? _self.lastLoginDate
          : lastLoginDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wallet: null == wallet
          ? _self.wallet
          : wallet // ignore: cast_nullable_to_non_nullable
              as String,
      healthTracker: null == healthTracker
          ? _self.healthTracker
          : healthTracker // ignore: cast_nullable_to_non_nullable
              as String,
      userSetting: freezed == userSetting
          ? _self.userSetting
          : userSetting // ignore: cast_nullable_to_non_nullable
              as UserSetting?,
    ));
  }

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res> get address {
    return $AddressCopyWith<$Res>(_self.address, (value) {
      return _then(_self.copyWith(address: value));
    });
  }

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSettingCopyWith<$Res>? get userSetting {
    if (_self.userSetting == null) {
      return null;
    }

    return $UserSettingCopyWith<$Res>(_self.userSetting!, (value) {
      return _then(_self.copyWith(userSetting: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _UserResponseModel implements UserResponseModel {
  const _UserResponseModel(
      {@JsonKey(name: 'username') required this.username,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'created_date') required this.createdDate,
      @JsonKey(name: 'updated_date') required this.updatedDate,
      @JsonKey(name: 'address') required this.address,
      @JsonKey(name: 'phone') required this.phone,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'email') required this.email,
      @JsonKey(name: 'gender') required this.gender,
      @JsonKey(name: 'birthdate') required this.birthdate,
      @JsonKey(name: 'is_completed_signup') required this.isCompletedSignup,
      @JsonKey(name: 'is_verify') required this.isVerify,
      @JsonKey(name: 'last_login_date') required this.lastLoginDate,
      @JsonKey(name: 'wallet') required this.wallet,
      @JsonKey(name: 'health_tracker') required this.healthTracker,
      @JsonKey(name: 'user_setting') this.userSetting});
  factory _UserResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserResponseModelFromJson(json);

  @override
  @JsonKey(name: 'username')
  final String username;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'id')
  final String id;
  @override
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @override
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @override
  @JsonKey(name: 'address')
  final Address address;
  @override
  @JsonKey(name: 'phone')
  final String phone;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'email')
  final String email;
  @override
  @JsonKey(name: 'gender')
  final String gender;
  @override
  @JsonKey(name: 'birthdate')
  final DateTime birthdate;
  @override
  @JsonKey(name: 'is_completed_signup')
  final bool isCompletedSignup;
  @override
  @JsonKey(name: 'is_verify')
  final bool isVerify;
  @override
  @JsonKey(name: 'last_login_date')
  final DateTime lastLoginDate;
  @override
  @JsonKey(name: 'wallet')
  final String wallet;
  @override
  @JsonKey(name: 'health_tracker')
  final String healthTracker;
  @override
  @JsonKey(name: 'user_setting')
  final UserSetting? userSetting;

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserResponseModelCopyWith<_UserResponseModel> get copyWith =>
      __$UserResponseModelCopyWithImpl<_UserResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserResponseModel &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.birthdate, birthdate) ||
                other.birthdate == birthdate) &&
            (identical(other.isCompletedSignup, isCompletedSignup) ||
                other.isCompletedSignup == isCompletedSignup) &&
            (identical(other.isVerify, isVerify) ||
                other.isVerify == isVerify) &&
            (identical(other.lastLoginDate, lastLoginDate) ||
                other.lastLoginDate == lastLoginDate) &&
            (identical(other.wallet, wallet) || other.wallet == wallet) &&
            (identical(other.healthTracker, healthTracker) ||
                other.healthTracker == healthTracker) &&
            (identical(other.userSetting, userSetting) ||
                other.userSetting == userSetting));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        username,
        firstName,
        lastName,
        isActive,
        id,
        createdDate,
        updatedDate,
        address,
        phone,
        countryCode,
        email,
        gender,
        birthdate,
        isCompletedSignup,
        isVerify,
        lastLoginDate,
        wallet,
        healthTracker,
        userSetting
      ]);

  @override
  String toString() {
    return 'UserResponseModel(username: $username, firstName: $firstName, lastName: $lastName, isActive: $isActive, id: $id, createdDate: $createdDate, updatedDate: $updatedDate, address: $address, phone: $phone, countryCode: $countryCode, email: $email, gender: $gender, birthdate: $birthdate, isCompletedSignup: $isCompletedSignup, isVerify: $isVerify, lastLoginDate: $lastLoginDate, wallet: $wallet, healthTracker: $healthTracker, userSetting: $userSetting)';
  }
}

/// @nodoc
abstract mixin class _$UserResponseModelCopyWith<$Res>
    implements $UserResponseModelCopyWith<$Res> {
  factory _$UserResponseModelCopyWith(
          _UserResponseModel value, $Res Function(_UserResponseModel) _then) =
      __$UserResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'username') String username,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'id') String id,
      @JsonKey(name: 'created_date') DateTime createdDate,
      @JsonKey(name: 'updated_date') DateTime updatedDate,
      @JsonKey(name: 'address') Address address,
      @JsonKey(name: 'phone') String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'gender') String gender,
      @JsonKey(name: 'birthdate') DateTime birthdate,
      @JsonKey(name: 'is_completed_signup') bool isCompletedSignup,
      @JsonKey(name: 'is_verify') bool isVerify,
      @JsonKey(name: 'last_login_date') DateTime lastLoginDate,
      @JsonKey(name: 'wallet') String wallet,
      @JsonKey(name: 'health_tracker') String healthTracker,
      @JsonKey(name: 'user_setting') UserSetting? userSetting});

  @override
  $AddressCopyWith<$Res> get address;
  @override
  $UserSettingCopyWith<$Res>? get userSetting;
}

/// @nodoc
class __$UserResponseModelCopyWithImpl<$Res>
    implements _$UserResponseModelCopyWith<$Res> {
  __$UserResponseModelCopyWithImpl(this._self, this._then);

  final _UserResponseModel _self;
  final $Res Function(_UserResponseModel) _then;

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? username = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? isActive = null,
    Object? id = null,
    Object? createdDate = null,
    Object? updatedDate = null,
    Object? address = null,
    Object? phone = null,
    Object? countryCode = null,
    Object? email = null,
    Object? gender = null,
    Object? birthdate = null,
    Object? isCompletedSignup = null,
    Object? isVerify = null,
    Object? lastLoginDate = null,
    Object? wallet = null,
    Object? healthTracker = null,
    Object? userSetting = freezed,
  }) {
    return _then(_UserResponseModel(
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as Address,
      phone: null == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _self.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      birthdate: null == birthdate
          ? _self.birthdate
          : birthdate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isCompletedSignup: null == isCompletedSignup
          ? _self.isCompletedSignup
          : isCompletedSignup // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerify: null == isVerify
          ? _self.isVerify
          : isVerify // ignore: cast_nullable_to_non_nullable
              as bool,
      lastLoginDate: null == lastLoginDate
          ? _self.lastLoginDate
          : lastLoginDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wallet: null == wallet
          ? _self.wallet
          : wallet // ignore: cast_nullable_to_non_nullable
              as String,
      healthTracker: null == healthTracker
          ? _self.healthTracker
          : healthTracker // ignore: cast_nullable_to_non_nullable
              as String,
      userSetting: freezed == userSetting
          ? _self.userSetting
          : userSetting // ignore: cast_nullable_to_non_nullable
              as UserSetting?,
    ));
  }

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res> get address {
    return $AddressCopyWith<$Res>(_self.address, (value) {
      return _then(_self.copyWith(address: value));
    });
  }

  /// Create a copy of UserResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSettingCopyWith<$Res>? get userSetting {
    if (_self.userSetting == null) {
      return null;
    }

    return $UserSettingCopyWith<$Res>(_self.userSetting!, (value) {
      return _then(_self.copyWith(userSetting: value));
    });
  }
}

/// @nodoc
mixin _$Address {
  @JsonKey(name: 'address_1')
  String get address1;
  @JsonKey(name: 'address_2')
  String get address2;
  @JsonKey(name: 'city')
  String get city;
  @JsonKey(name: 'country')
  String get country;
  @JsonKey(name: 'state')
  String get state;
  @JsonKey(name: 'zip_code')
  String get zipCode;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddressCopyWith<Address> get copyWith =>
      _$AddressCopyWithImpl<Address>(this as Address, _$identity);

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Address &&
            (identical(other.address1, address1) ||
                other.address1 == address1) &&
            (identical(other.address2, address2) ||
                other.address2 == address2) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, address1, address2, city, country, state, zipCode);

  @override
  String toString() {
    return 'Address(address1: $address1, address2: $address2, city: $city, country: $country, state: $state, zipCode: $zipCode)';
  }
}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res> {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) =
      _$AddressCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'address_1') String address1,
      @JsonKey(name: 'address_2') String address2,
      @JsonKey(name: 'city') String city,
      @JsonKey(name: 'country') String country,
      @JsonKey(name: 'state') String state,
      @JsonKey(name: 'zip_code') String zipCode});
}

/// @nodoc
class _$AddressCopyWithImpl<$Res> implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address1 = null,
    Object? address2 = null,
    Object? city = null,
    Object? country = null,
    Object? state = null,
    Object? zipCode = null,
  }) {
    return _then(_self.copyWith(
      address1: null == address1
          ? _self.address1
          : address1 // ignore: cast_nullable_to_non_nullable
              as String,
      address2: null == address2
          ? _self.address2
          : address2 // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _self.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _self.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Address implements Address {
  const _Address(
      {@JsonKey(name: 'address_1') required this.address1,
      @JsonKey(name: 'address_2') required this.address2,
      @JsonKey(name: 'city') required this.city,
      @JsonKey(name: 'country') required this.country,
      @JsonKey(name: 'state') required this.state,
      @JsonKey(name: 'zip_code') required this.zipCode});
  factory _Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  @override
  @JsonKey(name: 'address_1')
  final String address1;
  @override
  @JsonKey(name: 'address_2')
  final String address2;
  @override
  @JsonKey(name: 'city')
  final String city;
  @override
  @JsonKey(name: 'country')
  final String country;
  @override
  @JsonKey(name: 'state')
  final String state;
  @override
  @JsonKey(name: 'zip_code')
  final String zipCode;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AddressCopyWith<_Address> get copyWith =>
      __$AddressCopyWithImpl<_Address>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AddressToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Address &&
            (identical(other.address1, address1) ||
                other.address1 == address1) &&
            (identical(other.address2, address2) ||
                other.address2 == address2) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, address1, address2, city, country, state, zipCode);

  @override
  String toString() {
    return 'Address(address1: $address1, address2: $address2, city: $city, country: $country, state: $state, zipCode: $zipCode)';
  }
}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) =
      __$AddressCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'address_1') String address1,
      @JsonKey(name: 'address_2') String address2,
      @JsonKey(name: 'city') String city,
      @JsonKey(name: 'country') String country,
      @JsonKey(name: 'state') String state,
      @JsonKey(name: 'zip_code') String zipCode});
}

/// @nodoc
class __$AddressCopyWithImpl<$Res> implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address1 = null,
    Object? address2 = null,
    Object? city = null,
    Object? country = null,
    Object? state = null,
    Object? zipCode = null,
  }) {
    return _then(_Address(
      address1: null == address1
          ? _self.address1
          : address1 // ignore: cast_nullable_to_non_nullable
              as String,
      address2: null == address2
          ? _self.address2
          : address2 // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _self.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _self.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$UserSetting {
  @JsonKey(name: 'current_event')
  CurrentEvent get currentEvent;
  @JsonKey(name: 'updated_date')
  DateTime get updatedDate;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserSettingCopyWith<UserSetting> get copyWith =>
      _$UserSettingCopyWithImpl<UserSetting>(this as UserSetting, _$identity);

  /// Serializes this UserSetting to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserSetting &&
            (identical(other.currentEvent, currentEvent) ||
                other.currentEvent == currentEvent) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentEvent, updatedDate);

  @override
  String toString() {
    return 'UserSetting(currentEvent: $currentEvent, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class $UserSettingCopyWith<$Res> {
  factory $UserSettingCopyWith(
          UserSetting value, $Res Function(UserSetting) _then) =
      _$UserSettingCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'current_event') CurrentEvent currentEvent,
      @JsonKey(name: 'updated_date') DateTime updatedDate});

  $CurrentEventCopyWith<$Res> get currentEvent;
}

/// @nodoc
class _$UserSettingCopyWithImpl<$Res> implements $UserSettingCopyWith<$Res> {
  _$UserSettingCopyWithImpl(this._self, this._then);

  final UserSetting _self;
  final $Res Function(UserSetting) _then;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentEvent = null,
    Object? updatedDate = null,
  }) {
    return _then(_self.copyWith(
      currentEvent: null == currentEvent
          ? _self.currentEvent
          : currentEvent // ignore: cast_nullable_to_non_nullable
              as CurrentEvent,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrentEventCopyWith<$Res> get currentEvent {
    return $CurrentEventCopyWith<$Res>(_self.currentEvent, (value) {
      return _then(_self.copyWith(currentEvent: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _UserSetting implements UserSetting {
  const _UserSetting(
      {@JsonKey(name: 'current_event') required this.currentEvent,
      @JsonKey(name: 'updated_date') required this.updatedDate});
  factory _UserSetting.fromJson(Map<String, dynamic> json) =>
      _$UserSettingFromJson(json);

  @override
  @JsonKey(name: 'current_event')
  final CurrentEvent currentEvent;
  @override
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserSettingCopyWith<_UserSetting> get copyWith =>
      __$UserSettingCopyWithImpl<_UserSetting>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserSettingToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserSetting &&
            (identical(other.currentEvent, currentEvent) ||
                other.currentEvent == currentEvent) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentEvent, updatedDate);

  @override
  String toString() {
    return 'UserSetting(currentEvent: $currentEvent, updatedDate: $updatedDate)';
  }
}

/// @nodoc
abstract mixin class _$UserSettingCopyWith<$Res>
    implements $UserSettingCopyWith<$Res> {
  factory _$UserSettingCopyWith(
          _UserSetting value, $Res Function(_UserSetting) _then) =
      __$UserSettingCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'current_event') CurrentEvent currentEvent,
      @JsonKey(name: 'updated_date') DateTime updatedDate});

  @override
  $CurrentEventCopyWith<$Res> get currentEvent;
}

/// @nodoc
class __$UserSettingCopyWithImpl<$Res> implements _$UserSettingCopyWith<$Res> {
  __$UserSettingCopyWithImpl(this._self, this._then);

  final _UserSetting _self;
  final $Res Function(_UserSetting) _then;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentEvent = null,
    Object? updatedDate = null,
  }) {
    return _then(_UserSetting(
      currentEvent: null == currentEvent
          ? _self.currentEvent
          : currentEvent // ignore: cast_nullable_to_non_nullable
              as CurrentEvent,
      updatedDate: null == updatedDate
          ? _self.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrentEventCopyWith<$Res> get currentEvent {
    return $CurrentEventCopyWith<$Res>(_self.currentEvent, (value) {
      return _then(_self.copyWith(currentEvent: value));
    });
  }
}

/// @nodoc
mixin _$CurrentEvent {
  @JsonKey(name: 'attr')
  String get attr;

  /// Create a copy of CurrentEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CurrentEventCopyWith<CurrentEvent> get copyWith =>
      _$CurrentEventCopyWithImpl<CurrentEvent>(
          this as CurrentEvent, _$identity);

  /// Serializes this CurrentEvent to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CurrentEvent &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'CurrentEvent(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class $CurrentEventCopyWith<$Res> {
  factory $CurrentEventCopyWith(
          CurrentEvent value, $Res Function(CurrentEvent) _then) =
      _$CurrentEventCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'attr') String attr});
}

/// @nodoc
class _$CurrentEventCopyWithImpl<$Res> implements $CurrentEventCopyWith<$Res> {
  _$CurrentEventCopyWithImpl(this._self, this._then);

  final CurrentEvent _self;
  final $Res Function(CurrentEvent) _then;

  /// Create a copy of CurrentEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attr = null,
  }) {
    return _then(_self.copyWith(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CurrentEvent implements CurrentEvent {
  const _CurrentEvent({@JsonKey(name: 'attr') required this.attr});
  factory _CurrentEvent.fromJson(Map<String, dynamic> json) =>
      _$CurrentEventFromJson(json);

  @override
  @JsonKey(name: 'attr')
  final String attr;

  /// Create a copy of CurrentEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CurrentEventCopyWith<_CurrentEvent> get copyWith =>
      __$CurrentEventCopyWithImpl<_CurrentEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CurrentEventToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CurrentEvent &&
            (identical(other.attr, attr) || other.attr == attr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attr);

  @override
  String toString() {
    return 'CurrentEvent(attr: $attr)';
  }
}

/// @nodoc
abstract mixin class _$CurrentEventCopyWith<$Res>
    implements $CurrentEventCopyWith<$Res> {
  factory _$CurrentEventCopyWith(
          _CurrentEvent value, $Res Function(_CurrentEvent) _then) =
      __$CurrentEventCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'attr') String attr});
}

/// @nodoc
class __$CurrentEventCopyWithImpl<$Res>
    implements _$CurrentEventCopyWith<$Res> {
  __$CurrentEventCopyWithImpl(this._self, this._then);

  final _CurrentEvent _self;
  final $Res Function(_CurrentEvent) _then;

  /// Create a copy of CurrentEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attr = null,
  }) {
    return _then(_CurrentEvent(
      attr: null == attr
          ? _self.attr
          : attr // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
