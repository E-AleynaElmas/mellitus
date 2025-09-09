import 'package:json_annotation/json_annotation.dart';

part 'drug_model.g.dart';

@JsonSerializable()
class DrugModel {
  final String drugName;
  final int mg;
  final List<String> drugTime;

  DrugModel({
    required this.mg,
    required this.drugName,
    required this.drugTime,
  });

  factory DrugModel.fromJson(Map<String, dynamic> json) {
    return _$DrugModelFromJson(json);
  }
  DrugModel fromJson(Map<String, dynamic> json) {
    return _$DrugModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$DrugModelToJson(this);
  }
}
