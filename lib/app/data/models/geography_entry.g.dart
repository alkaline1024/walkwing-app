// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geography_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeographyEntry _$GeographyEntryFromJson(Map<String, dynamic> json) =>
    _GeographyEntry(
      id: (json['id'] as num).toInt(),
      provinceCode: (json['provinceCode'] as num).toInt(),
      provinceNameEn: json['provinceNameEn'] as String,
      provinceNameTh: json['provinceNameTh'] as String,
      districtCode: (json['districtCode'] as num).toInt(),
      districtNameEn: json['districtNameEn'] as String,
      districtNameTh: json['districtNameTh'] as String,
      subdistrictCode: (json['subdistrictCode'] as num).toInt(),
      subdistrictNameEn: json['subdistrictNameEn'] as String,
      subdistrictNameTh: json['subdistrictNameTh'] as String,
      postalCode: (json['postalCode'] as num).toInt(),
    );

Map<String, dynamic> _$GeographyEntryToJson(_GeographyEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'provinceCode': instance.provinceCode,
      'provinceNameEn': instance.provinceNameEn,
      'provinceNameTh': instance.provinceNameTh,
      'districtCode': instance.districtCode,
      'districtNameEn': instance.districtNameEn,
      'districtNameTh': instance.districtNameTh,
      'subdistrictCode': instance.subdistrictCode,
      'subdistrictNameEn': instance.subdistrictNameEn,
      'subdistrictNameTh': instance.subdistrictNameTh,
      'postalCode': instance.postalCode,
    };
