import 'package:flutter/material.dart';
import 'package:protfolio/controller/clrs.dart';
import 'package:provider/provider.dart';

class PortfolioProvider extends ChangeNotifier {
  bool isDarkMode = true;

  void toggleTheme() {
    isDarkMode = true;
    notifyListeners();
  }

  void toggleTheme1() {
    isDarkMode = false;
    notifyListeners();
  }
}
