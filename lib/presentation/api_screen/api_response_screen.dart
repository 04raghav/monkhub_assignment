import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:practice_project1/core/utils/common_appBar.dart';
import 'package:practice_project1/data/controllers/api_response_controller.dart';

class ApiResponseScreen extends StatefulWidget {
  const ApiResponseScreen({super.key});

  @override
  State<ApiResponseScreen> createState() => _ApiResponseScreenState();
}

class _ApiResponseScreenState extends State<ApiResponseScreen> {
  @override
  void initState() {
    // TODO: implement initState
    controller.init();
  }

  final controller = Get.find<ApiResponseController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('API Response Screen'),
      body: Obx(
        () => controller.isLoading
            ? Center(child: const CircularProgressIndicator())
            : ListView.builder(
                itemCount: controller.data.length,
                itemBuilder: (context, index) => ListTile(
                  tileColor: index % 2 == 0 ? Colors.grey[200] : Colors.white,
                  title: Text(controller.data[index].title ?? ''),
                  subtitle: Text(controller.data[index].body ?? ''),
                ),
              ),
      ),
    );
  }
}
