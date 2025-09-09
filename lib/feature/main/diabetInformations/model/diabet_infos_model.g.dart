// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diabet_infos_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiabetInfosModel _$DiabetInfosModelFromJson(Map<String, dynamic> json) =>
    DiabetInfosModel(
      details: json['details'] as List<dynamic>,
      title: json['title'] as String,
      id: (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$DiabetInfosModelToJson(DiabetInfosModel instance) =>
    <String, dynamic>{
      'details': instance.details,
      'id': instance.id,
      'title': instance.title,
    };
