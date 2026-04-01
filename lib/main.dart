import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice_project1/core/constants/app_bindings.dart';
import 'package:practice_project1/presentation/splash/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: SplashScreen(), initialBinding: MyAppBindings());
  }
}
