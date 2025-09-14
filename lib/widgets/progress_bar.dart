import 'package:asymmetri_assesment/models/my_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/my_controller.dart';

class ProgressBar extends StatelessWidget {
  final MyColor color;
  final int currentIndex;
  final int index;
  final bool animate;

  const ProgressBar({
    super.key,
    required this.color,
    required this.currentIndex,
    required this.index,
    required this.animate,
  });

  LinearGradient _getGradient() {
    return LinearGradient(
      colors: [color.color, Colors.black],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<MyController>();
    final isReverse = c.data.isReverse.value;

    final isFilled = isReverse
        ? index >= currentIndex && currentIndex >= 0
        : index <= currentIndex && currentIndex >= 0;
    return Container(
      height: 20,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2.0),
        borderRadius: BorderRadius.all(Radius.circular(16.0)),
        color: Colors.transparent,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(16.0)),
        child: Align(
          alignment: isReverse ? Alignment.centerRight : Alignment.centerLeft,
          child: animate
              ? AnimatedFractionallySizedBox(
                  duration: Duration(milliseconds: isFilled ? c.functions.getDelay() : 0),
                  widthFactor: isFilled ? 1 : 0,
                  child: Container(
                    decoration: BoxDecoration(gradient: _getGradient()),
                  ),
                )
              : FractionallySizedBox(
                  widthFactor: isFilled ? 1.0 : 0.0,
                  child: Container(
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: isFilled ? _getGradient() : null,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
