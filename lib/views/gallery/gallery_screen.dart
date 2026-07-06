import 'package:flutter/material.dart';
import 'package:photo_gallery_app/services/image_picker_service.dart';
import 'package:photo_gallery_app/views/gallery/upload_photo_screen.dart';
import '../../viewmodels/gallery_viewmodel.dart';
import '../../models/photo_model.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final GalleryViewModel viewModel = GalleryViewModel();
  final ImagePickerService picker = ImagePickerService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Gallery"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await viewModel.authService.logout();
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
  child: const Icon(Icons.add),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const UploadPhotoScreen(),
      ),
    );
  },
),
      body: StreamBuilder<List<PhotoModel>>(
        stream: viewModel.getPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
  return Center(
    child: Text(snapshot.error.toString()),
  );
}

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No photos found"));
          }

          final photos = snapshot.data!;

          if (photos.isEmpty) {
            return const Center(child: Text("No photos uploaded yet"));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final photo = photos[index];
              return Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(photo.imageUrl, fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await viewModel.deletePhoto(photo.id);
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
