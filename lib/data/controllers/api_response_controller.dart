import 'dart:convert';

import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:get/state_manager.dart';
import 'package:practice_project1/data/models/sample_model.dart';

class ApiResponseController extends GetxController {
  static const String url = "https://jsonplaceholder.typicode.com/";

  final RxList<sampleData> _data = <sampleData>[].obs;
  List<sampleData> get data => _data;

  final Rx<bool> _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  void init() {
    getPosts();
  }

  void getPosts() async {
    _isLoading.value = true;
    try {
      final res = await http.get(Uri.parse('$url/posts'), headers: {
        'Accept': 'application/json',
        'User-Agent': 'practice_project1/1.0',
      });
      if (res.statusCode == 200) {
        List decodedData = jsonDecode(res.body);
        _data.value = decodedData
            .map((item) => sampleData.fromJson(item))
            .toList();
      }
      else{
        Get.snackbar('Error', 'Failed to load data: ${res.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    } finally {
      _isLoading.value = false;
    }
    print(isLoading);
  }
}
