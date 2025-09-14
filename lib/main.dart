import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/my_controller.dart';
import 'widgets/logo_widget.dart';
import 'widgets/color_dropdown.dart';
import 'widgets/speed_slider.dart';
import 'widgets/total_items_field.dart';
import 'widgets/items_in_line_field.dart';
import 'widgets/reverse_toggle.dart';
import 'widgets/progress_grid.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(MyController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final MyController c = Get.find<MyController>();

    return Obx(() => GetMaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: c.data.selectedColor.value.color,
          brightness: Brightness.light,
        ),
        textTheme: Typography.material2021().black.apply(
          bodyColor: c.data.selectedColor.value.color,
          displayColor: c.data.selectedColor.value.color,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white, // background
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: c.data.selectedColor.value.color),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: c.data.selectedColor.value.color),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: c.data.selectedColor.value.color, width: 2),
          ),
          labelStyle: TextStyle(color: c.data.selectedColor.value.color),
          hintStyle: TextStyle(color: c.data.selectedColor.value.color),
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const LogoWidget(),
                  const SizedBox(height: 20),
                  const ColorDropdown(),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: const SpeedSlider(),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: const TotalItemsField(),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: const ItemsInLineField(),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: const ReverseToggle(),
                  ),
                  const SizedBox(height: 20),
                  const ProgressGrid(),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }
}

