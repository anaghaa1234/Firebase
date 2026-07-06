import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage() async {
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage == null) {
      print("No Image Selected");
      return null;
    }

    print("Selected Image: ${pickedImage.path}");

    return File(pickedImage.path);
  }
}