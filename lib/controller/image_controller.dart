import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class ImageController with ChangeNotifier {
  Uint8List? _image;
  Uint8List? get image => _image;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? selectedImage = await picker.pickImage(source: ImageSource.gallery);
    if (selectedImage != null) {
      _image = await selectedImage.readAsBytes();
      notifyListeners();
    }
  }
}
