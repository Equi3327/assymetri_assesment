import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';

class ReverseToggle extends StatelessWidget {
  const ReverseToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return Obx(
      () => SwitchListTile(
        title: Text(
          "Reverse",
          style: TextStyle(color: c.data.selectedColor.value.color),
        ),
        value: c.data.isReverse.value,
        onChanged: (val) {
          c.data.isReverse.value = val;
          c.functions.restartProgress();
        },
      ),
    );
  }
}
