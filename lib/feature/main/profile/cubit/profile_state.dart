part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class DrugTimeChanged extends ProfileState {}

class DrugDailyAmountAdded extends ProfileState {}
