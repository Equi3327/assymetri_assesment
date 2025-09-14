import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';

class TotalItemsField extends StatelessWidget {
  const TotalItemsField({super.key});
  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();
    return TextField(
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
        labelText: "Total Items",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          borderSide: BorderSide(),
        ),
      ),
      onChanged: (val) {
        int parsed = int.tryParse(val) ?? c.data.totalItems.value;
        if (parsed > 30) {
          Get.snackbar(
            'Error',
            'Maximum value allowed is 30',
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 3),
          );

          return;
        }
        final clamped = parsed.clamp(0, 30);
        c.data.totalItems.value = clamped;
        if (c.data.currentIndex.value >= clamped) {
          c.data.currentIndex.value = clamped - 1;
        }
      },
    );
  }
}
