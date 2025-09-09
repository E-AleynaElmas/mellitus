import 'package:json_annotation/json_annotation.dart';

import '../../../../product/utils/converter/time_converter.dart';
part 'health_model.g.dart';

@JsonSerializable()
class HealthModel {
  num? point;
  @JsonKey(fromJson: TimeStampConverter.dateTimeFromTimestamp)
  DateTime? date;
  HealthModel(this.point, this.date);

  HealthModel fromJson(Map<String, dynamic> json) {
    return _$HealthModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$HealthModelToJson(this);
  }

  factory HealthModel.fromJson(Map<String, dynamic> json) {
    return _$HealthModelFromJson(json);
  }
}

class StepModel extends HealthModel {
  StepModel(num? point, DateTime? date) : super(point, date);
}

class ActivityModel extends HealthModel {
  ActivityModel(num? point, DateTime? date) : super(point, date);
}

class BedTimeModel extends HealthModel {
  BedTimeModel(num? point, DateTime? date) : super(point, date);
}

class GlucoseModel extends HealthModel {
  GlucoseModel(num? point, DateTime? date) : super(point, date);
}
