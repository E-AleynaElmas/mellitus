// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drug_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DrugModel _$DrugModelFromJson(Map<String, dynamic> json) => DrugModel(
      mg: (json['mg'] as num).toInt(),
      drugName: json['drugName'] as String,
      drugTime:
          (json['drugTime'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$DrugModelToJson(DrugModel instance) => <String, dynamic>{
      'drugName': instance.drugName,
      'mg': instance.mg,
      'drugTime': instance.drugTime,
    };
