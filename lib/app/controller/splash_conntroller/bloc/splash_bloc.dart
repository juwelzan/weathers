// ignore_for_file: avoid_print

import 'package:bloc/bloc.dart';
part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState()) {
    on<SplashStart>(_splashStart);
    on<SplashEnd>(_splashEnd);
  }
  Future<void> _splashStart(
    SplashStart event,
    Emitter<SplashState> emit,
  ) async {
    await Future.delayed(Duration(seconds: 3), () {
      add(SplashEnd());
      print("object11");
    });
    print("object");
  }

  void _splashEnd(SplashEnd event, Emitter<SplashState> emit) {
    emit(state.copyWith(isSplash: true));
    print(state.isSplash);
  }
}
