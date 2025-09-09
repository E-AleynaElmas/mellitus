// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthModel _$HealthModelFromJson(Map<String, dynamic> json) => HealthModel(
      json['point'] as num?,
      TimeStampConverter.dateTimeFromTimestamp(json['date']),
    );

Map<String, dynamic> _$HealthModelToJson(HealthModel instance) =>
    <String, dynamic>{
      'point': instance.point,
      'date': instance.date?.toIso8601String(),
    };
