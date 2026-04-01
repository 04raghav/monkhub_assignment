import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:practice_project1/core/utils/common_appBar.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  File? _imageFile;

  Future<void> _pickImage(ImageSource source) async {
    final XFile? result = await ImagePicker().pickImage(
      source: source,
      imageQuality: 50,
    );

    if (result == null || !mounted) {
      return;
    }

    setState(() {
      _imageFile = File(result.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Image Picker'),
      body: Container(
        padding: EdgeInsets.all(20),
        height: 200,
        child: _imageFile != null
            ? Center(child: Image.file(_imageFile!, fit: BoxFit.contain))
            : Column(
                children: [
                  GestureDetector(
                    onTap: () => _pickImage(ImageSource.camera),
                    child: Container(
                      height: 60,
                      padding: EdgeInsets.all(20),
                      width: double.infinity,
                      child: Text('Open Camera'),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => _pickImage(ImageSource.gallery),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      height: 60,
                      child: Text('Choose from Gallery'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
