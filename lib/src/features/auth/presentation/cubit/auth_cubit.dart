import 'dart:async';
import 'package:bloc/bloc.dart';

class AuthCubit extends Cubit<int> {
  AuthCubit() : super(0);

  Timer? _timer;
  int _seconds = 30;

  int get secondsLeft => _seconds;

  void startOtpTimer() {
    _timer?.cancel();
    _seconds = 30;
    emit(_seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _seconds--;
      emit(_seconds);
      if (_seconds <= 0) {
        t.cancel();
      }
    });
  }

  void dispose() {
    _timer?.cancel();
  }
}
