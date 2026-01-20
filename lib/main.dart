import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_meteo/view/homescreen_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      themeMode: ThemeMode.light,
      home: HomescreenView(),
    );
  }
}
