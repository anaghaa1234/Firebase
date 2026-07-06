import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class CloudinaryService {
  static const String cloudName = "dmyjjkvr3";

  static const String uploadPreset = "PhotoGalleryApp";

  Future<String?> uploadImage(File imageFile) async {
    try {
      print("CLOUDINARY UPLOAD STARTED");

      if (!await imageFile.exists()) {
        print("ERROR: Image file does not exist.");
        return null;
      }

      print("Image Path: ${imageFile.path}");
      print("Image Size: ${await imageFile.length()} bytes");

      final uri = Uri.parse(
        "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
      );

      print("Cloudinary URL: $uri");

      final request = http.MultipartRequest("POST", uri);

      request.fields["upload_preset"] = uploadPreset;

      request.files.add(
        await http.MultipartFile.fromPath(
          "file",
          imageFile.path,
        ),
      );

      print("Sending request to Cloudinary...");

      final streamedResponse = await request.send();

      print("Request completed.");

      final response = await http.Response.fromStream(streamedResponse);

      print("Status Code: ${response.statusCode}");
      print("Response Body:");
      print(response.body);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        print("Upload Successful");
        print("Secure URL: ${data["secure_url"]}");

        return data["secure_url"];
      } else {
        print("Cloudinary Upload Failed");
        return null;
      }
    } catch (e, stackTrace) {
      print(" CLOUDINARY EXCEPTION ");
      print(e);
      print(stackTrace);
      return null;
    }
  }
}