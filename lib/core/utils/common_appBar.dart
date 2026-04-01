import 'package:flutter/material.dart';
import 'package:get/get.dart';

AppBar commonAppBar(String title,{bool? hideBackButton}) {
  return AppBar(
    leading: hideBackButton == true
        ? null
        : GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back_ios_new_outlined),
          ),
    title: Text(title),
    centerTitle: true,
  );
}
