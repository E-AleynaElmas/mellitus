import 'package:json_annotation/json_annotation.dart';

import '../../../../product/utils/converter/time_converter.dart';

part 'doctor_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DoctorModel {
  @JsonKey(fromJson: TimeStampConverter.dateTimeFromTimestamp)
  final DateTime? createdDate;
  final String? name;
  final String? email;
  final String? id;
  final bool? isDoctor;
  final String? profession;

  DoctorModel({this.createdDate, this.email, this.name, this.id, this.isDoctor, this.profession});

  DoctorModel fromJson(Map<String, dynamic> json) {
    return _$DoctorModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$DoctorModelToJson(this);
  }
}
