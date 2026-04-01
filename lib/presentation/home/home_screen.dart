import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:practice_project1/core/utils/common_appBar.dart';
import 'package:practice_project1/presentation/api_screen/api_response_screen.dart';
import 'package:practice_project1/presentation/image_screen/image_display_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Home Screen',hideBackButton: true),
      body: Animate(
        effects: [
          FadeEffect(duration: const Duration(seconds: 2,milliseconds: 500)),
        ],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Get.to(() => ApiResponseScreen());
                },
                child: Text('Navigate to API Response Screen'),
              ),
               ElevatedButton(
                onPressed: () {
                  Get.to(() => ImagePickerScreen());
                },
                child: Text('Navigate to Image Picker Screen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
