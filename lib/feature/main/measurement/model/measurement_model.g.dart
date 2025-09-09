// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'measurement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeasurementModel _$MeasurementModelFromJson(Map<String, dynamic> json) =>
    MeasurementModel(
      (json['measurementValue'] as num?)?.toInt(),
      TimeStampConverter.dateTimeFromTimestamp(json['dateTime']),
    );

Map<String, dynamic> _$MeasurementModelToJson(MeasurementModel instance) =>
    <String, dynamic>{
      'measurementValue': instance.measurementValue,
      'dateTime': instance.dateTime?.toIso8601String(),
    };
