
import 'dart:async';

import 'package:flutter/cupertino.dart';

class TimerProvider extends ChangeNotifier {
  Timer? _timer;
  int _seconds = 0;

  int get seconds => _seconds;

  void startTime() {

    _timer?.cancel();
    _timer=Timer.periodic(Duration(seconds: 1), (timer){
      _seconds++;
      notifyListeners();
    });

  }

  void stoptTime() {
    _timer?.cancel();
    notifyListeners();

  }

  void resetTime() {
    _timer?.cancel();
    _seconds=0;
    notifyListeners();
  }
}
