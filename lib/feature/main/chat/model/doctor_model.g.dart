// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorModel _$DoctorModelFromJson(Map<String, dynamic> json) => DoctorModel(
      createdDate:
          TimeStampConverter.dateTimeFromTimestamp(json['createdDate']),
      email: json['email'] as String?,
      name: json['name'] as String?,
      id: json['id'] as String?,
      isDoctor: json['isDoctor'] as bool?,
      profession: json['profession'] as String?,
    );

Map<String, dynamic> _$DoctorModelToJson(DoctorModel instance) =>
    <String, dynamic>{
      'createdDate': instance.createdDate?.toIso8601String(),
      'name': instance.name,
      'email': instance.email,
      'id': instance.id,
      'isDoctor': instance.isDoctor,
      'profession': instance.profession,
    };
