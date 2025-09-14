import 'package:asymmetri_assesment/models/my_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';

class ColorDropdown extends StatelessWidget {
  const ColorDropdown({super.key});
  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 300,
      ),
      child: Obx(() {
        return SizedBox(
          height: 70,
          child: Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.grey.shade50,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<MyColor>(
                  isExpanded: true,
                  value: c.data.selectedColor.value,
                  items: c.data.colors
                      .map((col) => DropdownMenuItem(value: col, child: Text(col.name)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      c.data.selectedColor.value = val;
                    }
                  },
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
