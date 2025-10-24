import 'package:flutter/material.dart';
import 'package:protfolio/controller/portfolio_provider.dart';
import 'package:protfolio/view/mobile/portfolio_screen_mob.dart';
import 'package:protfolio/view/portfolio_screen.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) {
        return PortfolioProvider();
      },
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'apr'),
        debugShowCheckedModeBanner: false,
        home: (MediaQuery.of(context).size.width < 900)
            ? PortfolioScreenMob()
            : PortfolioScreen(),
      ),
    );
  }
}
