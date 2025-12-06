import 'package:flutter/material.dart';

class ColorProvider extends ChangeNotifier {
  Color _color = Colors.blue; // default color

  Color get color => _color;

  void setColor(Color newColor) {
    if (newColor != _color) {
      _color = newColor;
      notifyListeners();
    }
  }
}
