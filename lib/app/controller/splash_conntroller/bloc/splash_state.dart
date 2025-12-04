part of 'splash_bloc.dart';

class SplashState {
  final bool isSplash;
  SplashState({this.isSplash = false});
  SplashState copyWith({bool? isSplash}) {
    return SplashState(isSplash: isSplash ?? this.isSplash);
  }
}
