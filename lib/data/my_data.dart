import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/my_color.dart';

class MyData {
  final RxList<MyColor> colors = <MyColor>[
    const MyColor('Blue', Colors.blueAccent),
    const MyColor('Red', Colors.redAccent),
    const MyColor('Green', Colors.green),
    const MyColor('Purple', Colors.purpleAccent),
  ].obs;
  final Rx<MyColor> selectedColor = const MyColor('Green', Colors.green).obs;
  final RxInt speed = 2.obs;
  final RxInt totalItems = 1.obs;
  final RxInt itemsInLine = 1.obs;
  final RxBool isReverse = false.obs;
  final RxInt currentIndex = (-1).obs;
}
