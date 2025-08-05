import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/color_code/controller/color_controller.dart';

class ColorScreen extends GetWidget<ColorCodeController> {
  const ColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Color Code picker")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            Row(
              spacing: 5,
              children: [
                Text("selectedColor"),
                Obx(() => Container(height: 50, width: 50, color: controller.selectedColor.value)),
                SizedBox(height: 50, child: VerticalDivider()),
                ...List.generate(
                  controller.colorStops.length,
                  (index) => InkWell(
                    onTap: () {
                      controller.selectedColor.value = controller.colorStops[index].colorObject;
                      controller.colorController.text =
                          controller.colorStops[index].value.toString();
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      color: controller.colorStops[index].colorObject,
                    ),
                  ),
                ),
              ],
            ),
            TextField(
              controller: controller.colorController,
              keyboardType: TextInputType.numberWithOptions(),
              onSubmitted: (value) {
                final val = int.parse(value ?? '0');
                controller.updateColor(val);
              },
            ),
          ],
        ),
      ),
    );
  }
}
