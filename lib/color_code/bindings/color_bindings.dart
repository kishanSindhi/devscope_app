import 'package:get/get.dart';
import 'package:kishan_practicle/color_code/controller/color_controller.dart';

class ColorBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ColorCodeController());
  }
}
