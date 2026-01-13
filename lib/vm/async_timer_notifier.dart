import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final timerProvider = AsyncNotifierProvider<TimerAsyncNotifier, int>(
  TimerAsyncNotifier.new,
);

class TimerAsyncNotifier extends AsyncNotifier<int> {
  Timer? _timer;

  @override
  FutureOr<int> build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return 0;
  }

  void start() {
    if (_timer != null) {
      print('Timer is disposed');
      return;
    }

    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      state = AsyncData(state.value! + 1);
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }
}
