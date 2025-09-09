part of 'diabet_infos_cubit.dart';

@immutable
abstract class DiabetInfosState {}

class DiabetInfosInitial extends DiabetInfosState {}

class DiabetInfosLoading extends DiabetInfosState {}

class DiabetInfosFetch extends DiabetInfosState {}
