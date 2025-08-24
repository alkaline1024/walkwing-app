// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gashapon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GashaponMachineModel _$GashaponMachineModelFromJson(
        Map<String, dynamic> json) =>
    _GashaponMachineModel(
      apiModel: GashaponMachinePublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$GashaponMachineModelToJson(
        _GashaponMachineModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };
