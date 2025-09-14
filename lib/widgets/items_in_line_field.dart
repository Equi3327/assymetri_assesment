import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';

class ItemsInLineField extends StatelessWidget {
  const ItemsInLineField({super.key});
  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return TextField(
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
        labelText: "Items in Line",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          borderSide: BorderSide(),
        ),
      ),
      onChanged: (val) {
        int parsed = int.tryParse(val) ?? c.data.itemsInLine.value;
        if (parsed > 15) {
          Get.snackbar(
            'Error',
            'Maximum value allowed is 15',
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 3),
          );
          return;
        }
        c.data.itemsInLine.value = parsed.clamp(1, 15);
      },
    );
  }
}
