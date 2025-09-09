part of 'measurement_cubit.dart';

@immutable
abstract class MeasurementState {}

class MeasurementInitial extends MeasurementState {}

class MeasurementFetch extends MeasurementState {}

class MeasurementDateChanged extends MeasurementState {}

class MeasurementTimeChanged extends MeasurementState {}
