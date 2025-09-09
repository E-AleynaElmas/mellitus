import 'package:json_annotation/json_annotation.dart';

import '../../../../product/utils/converter/time_converter.dart';
part 'measurement_model.g.dart';

@JsonSerializable()
class MeasurementModel {
  int? measurementValue;
  @JsonKey(fromJson: TimeStampConverter.dateTimeFromTimestamp)
  DateTime? dateTime;

  MeasurementModel(this.measurementValue, this.dateTime);

  MeasurementModel fromJson(Map<String, dynamic> json) {
    return _$MeasurementModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$MeasurementModelToJson(this);
  }

  factory MeasurementModel.fromJson(Map<String, dynamic> json) {
    return _$MeasurementModelFromJson(json);
  }
}
