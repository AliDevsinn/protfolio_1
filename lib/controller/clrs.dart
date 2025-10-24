import 'package:flutter/material.dart';
import 'package:protfolio/controller/portfolio_provider.dart';
import 'package:provider/provider.dart';

class Clrs {
  static Color darkTextClr(BuildContext context) {
    return context.watch<PortfolioProvider>().isDarkMode
        ? Color(0xff444452)
        : Color.fromARGB(255, 227, 227, 232);
  }

  final PortfolioProvider provider = PortfolioProvider();
  static const Color bgClr = Colors.white;
  static const Color bgClr2 = Color(0xff171C28);

  static const Color Blue = Color(0xff0881FF);
  static const Color green = Color(0xffBAE67E);
  static const Color grey = Color(0xff808080);
}
