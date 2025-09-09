// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      createdDate:
          TimeStampConverter.dateTimeFromTimestamp(json['createdDate']),
      email: json['email'] as String?,
      name: json['name'] as String?,
      photoUrl: json['photoUrl'] as String?,
      id: json['id'] as String?,
      gender: json['gender'] as String?,
      age: (json['age'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      weight: (json['weight'] as num?)?.toDouble(),
      amountOfWater: (json['amountOfWater'] as num?)?.toDouble(),
      numberOfSteps: (json['numberOfSteps'] as num?)?.toInt(),
      relativePhoneNumber: json['relativePhoneNumber'] as String?,
      usedDrags: (json['usedDrags'] as List<dynamic>?)
          ?.map((e) => DrugModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'createdDate': instance.createdDate?.toIso8601String(),
      'name': instance.name,
      'photoUrl': instance.photoUrl,
      'email': instance.email,
      'id': instance.id,
      'gender': instance.gender,
      'age': instance.age,
      'height': instance.height,
      'weight': instance.weight,
      'amountOfWater': instance.amountOfWater,
      'numberOfSteps': instance.numberOfSteps,
      'relativePhoneNumber': instance.relativePhoneNumber,
      'usedDrags': instance.usedDrags?.map((e) => e.toJson()).toList(),
    };
