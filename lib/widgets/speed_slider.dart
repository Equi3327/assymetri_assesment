import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';

class SpeedSlider extends StatelessWidget {
  const SpeedSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return Obx(() {
      const speedLabels = ["SLOW", "SMOOTH", "FAST"]; // index 0 → 1, index 1 → 2, index 2 → 3
      final label = speedLabels[c.data.speed.value - 1];
      return Slider(
        min: 1,
        max: 3,
        divisions: 2,
        label: label,
        value: c.data.speed.value.toDouble(),
        onChanged: (val) {
          c.data.speed.value = val.toInt();
          c.functions.startProgress();
        },
      );
    });
  }
}
