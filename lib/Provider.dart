import 'package:flutter/material.dart';
class CounterProvider extends ChangeNotifier {
  double green_color = 0;
  double blue_color = 0;
  double red_color = 0;
  void updateGreen(double v) { green_color = v; notifyListeners(); }
  void updateRed(double v) { red_color = v; notifyListeners(); }
  void updateBlue(double v) { blue_color = v; notifyListeners(); }
}