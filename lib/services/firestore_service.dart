import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/photo_model.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> photos =
      FirebaseFirestore.instance.collection('photos');

  Future<void> addPhoto(PhotoModel photo) async {
  try {
    await photos.add(photo.toMap());
    print("Firestore document added successfully");
  } catch (e) {
    print("Firestore Error: $e");
    rethrow;
  }
}

  Future<void> deletePhoto(String docId) async {
    await photos.doc(docId).delete();
  }

  Stream<List<PhotoModel>> getPhotos(String userId) {
    return photos
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => PhotoModel.fromMap(doc.id, doc.data()))
              .toList();
        });
  }
}