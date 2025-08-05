import 'dart:ui';

class ColorModel {
  final int value;
  final List<int> color; // [r, g, b]

  ColorModel(this.value, this.color);

  Color get colorObject => Color.fromRGBO(color[0], color[1], color[2], 1);
}
