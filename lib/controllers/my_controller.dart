import 'package:get/get.dart';
import '../data/my_data.dart';
import '../utils/my_functions.dart';

class MyController extends GetxController {
  final MyData data = MyData();
  late final MyFunctions functions;

  @override
  void onInit() {
    super.onInit();
    functions = MyFunctions(data);
    functions.startProgress();
  }

  @override
  void onClose() {
    functions.dispose();
    super.onClose();
  }
}
