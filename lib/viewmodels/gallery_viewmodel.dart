import 'dart:io';

import 'package:photo_gallery_app/models/photo_model.dart';
import 'package:photo_gallery_app/services/auth_service.dart';
import 'package:photo_gallery_app/services/cloudinary_service.dart';
import 'package:photo_gallery_app/services/firestore_service.dart';

class GalleryViewModel {
  final CloudinaryService cloudinaryService = CloudinaryService();
  final FirestoreService firestoreService = FirestoreService();
  final AuthService authService = AuthService();

  Future<void> uploadImage(File imageFile) async {
    try {
      print(" Upload Started");

      final String? imageUrl =
          await cloudinaryService.uploadImage(imageFile);

      print("Cloudinary URL: $imageUrl");

      if (imageUrl == null) {
  throw Exception("Cloudinary returned null. Check the terminal for the actual error.");
}

      final user = authService.currentUser;

      if (user == null) {
        throw Exception("No user is logged in.");
      }

      final photo = PhotoModel(
        id: '',
        imageUrl: imageUrl,
        userId: user.uid,
        createdAt: DateTime.now(),
      );

      print("Saving image to Firestore...");

      await firestoreService.addPhoto(photo);

      print("Photo saved successfully.");

    } catch (e) {
      print("GalleryViewModel Error: $e");
      rethrow;
    }
  }

  Stream<List<PhotoModel>> getPhotos() {
    final user = authService.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return firestoreService.getPhotos(user.uid);
  }

  Future<void> deletePhoto(String docId) async {
    try {
      await firestoreService.deletePhoto(docId);
      print("Photo deleted successfully.");
    } catch (e) {
      print("Delete Error: $e");
      rethrow;
    }
  }

  Future<void> logout() async {
    await authService.logout();
  }
}