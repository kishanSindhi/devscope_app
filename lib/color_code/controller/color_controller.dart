import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/color_code/color_model.dart' show ColorModel;

class ColorCodeController extends GetxController {
  // RxInt selectedValue = 9.obs;
  Rx<Color> selectedColor = Color.fromRGBO(255, 0, 0, 1).obs;
  final colorController = TextEditingController();

  List<ColorModel> colorStops = [
    ColorModel(1, [255, 0, 0]), // Red
    ColorModel(5, [238, 200, 2]), // Orange-ish
    ColorModel(10, [0, 0, 255]), // Blue
  ];

  @override
  void onInit() {
    super.onInit();
    init();
  }

  void init() {
    updateColor(9);
  }

  void updateColor(int stop) {
    final color = getColorFromValue(stop, colorStops);
    selectedColor.value = Color.fromRGBO(color[0], color[1], color[2], 1);
  }

  List<int> getColorFromValue(int inputValue, List<ColorModel> colorStops) {
    if (inputValue <= colorStops.first.value) {
      return colorStops.first.color;
    }
    if (inputValue >= colorStops.last.value) {
      return colorStops.last.color;
    }

    for (int i = 0; i < colorStops.length - 1; i++) {
      final current = colorStops[i];
      final next = colorStops[i + 1];

      if (inputValue >= current.value && inputValue <= next.value) {
        double t = (inputValue - current.value) / (next.value - current.value);

        int r = (current.color[0] + t * (next.color[0] - current.color[0])).round();
        int g = (current.color[1] + t * (next.color[1] - current.color[1])).round();
        int b = (current.color[2] + t * (next.color[2] - current.color[2])).round();

        return [r, g, b];
      }
    }

    // fallback (should not be reached if colorStops are valid)
    return [0, 0, 0];
  }
}
