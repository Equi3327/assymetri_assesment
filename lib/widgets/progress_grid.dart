import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_controller.dart';
import 'progress_bar.dart';

class ProgressGrid extends StatelessWidget {
  const ProgressGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return Obx(() {
      final itemsInLine = c.data.itemsInLine.value;
      final totalItems = c.data.totalItems.value;
      if (itemsInLine == 0) {
        return const SizedBox.shrink();
      }

      final rows = <Widget>[];
      for (int i = 0; i < totalItems; i += itemsInLine) {
        final rowCount = (i + itemsInLine > totalItems)
            ? totalItems - i
            : itemsInLine;

        final rowItems = List.generate(rowCount, (j) {
          final index = i + j;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: ProgressBar(
                index: index,
                currentIndex: c.data.currentIndex.value,
                color: c.data.selectedColor.value,
                animate: c.data.currentIndex.value >= -1,
              ),
            ),
          );
        });

        rows.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int k = 0; k < (itemsInLine - rowCount) ~/ 2; k++)
                const Expanded(child: SizedBox()),
              ...rowItems,
              for (int k = 0; k < (itemsInLine - rowCount + 1) ~/ 2; k++)
                const Expanded(child: SizedBox()),
            ],
          ),
        );
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: rows,
      );
    });
  }
}
