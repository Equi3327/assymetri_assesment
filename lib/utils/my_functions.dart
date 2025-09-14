import 'dart:async';
import '../data/my_data.dart';

class MyFunctions {
  final MyData data;
  Timer? _timer;

  MyFunctions(this.data);

  void startProgress() {
    stopProgress();
      data.currentIndex.value = data.isReverse.value
          ? data.totalItems.value - 1
          : -1;

    int delay = getDelay();
    _timer = Timer.periodic(Duration(milliseconds: delay), (_) {
      if (data.isReverse.value) {
        if (data.currentIndex.value > 0) {
          data.currentIndex.value--;
        } else {
          data.currentIndex.value = data.totalItems.value;
        }
      } else {
        if (data.currentIndex.value < data.totalItems.value - 1) {
          data.currentIndex.value++;
        } else {
          data.currentIndex.value = -1;
        }
      }
    });
  }

  void stopProgress() {
    _timer?.cancel();
    _timer = null;
  }

  void restartProgress() {
    stopProgress();
    startProgress();
  }

  int getDelay() {
    switch (data.speed.value) {
      case 1:
        return 2000;
      case 3:
        return 500;
      case 2:
      default:
        return 1000;
    }
  }

  void dispose() {
    stopProgress();
  }
}
