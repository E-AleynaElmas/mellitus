part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthPageChanged extends AuthState {}

class LoginComplete extends AuthState {
  final UserCredential credential;

  LoginComplete(this.credential);
}

class SignupPhotoUpdated extends AuthState {}

class InformRelationState extends AuthState {}

class IsDoctorState extends AuthState {}

class SignupComplete extends AuthState {
  final UserCredential credential;

  SignupComplete(this.credential);
}
