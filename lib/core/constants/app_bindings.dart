import 'package:get/get.dart';
import 'package:practice_project1/data/controllers/api_response_controller.dart';

class MyAppBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<ApiResponseController>(() => ApiResponseController(), fenix: true);
  }
}
