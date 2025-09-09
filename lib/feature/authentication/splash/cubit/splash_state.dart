part of 'splash_cubit.dart';

@immutable
abstract class SplashState {}

class SplashInitial extends SplashState {}

class SplashNavigate extends SplashState {
  final PageRouteInfo pageInfoRoute;

  SplashNavigate(this.pageInfoRoute);
}
