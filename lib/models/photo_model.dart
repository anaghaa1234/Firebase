class PhotoModel {
  final String id;
  final String imageUrl;
  final String userId;
  final DateTime createdAt;

  PhotoModel({
    required this.id,
    required this.imageUrl,
    required this.userId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'userId': userId,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory PhotoModel.fromMap(String id, Map<String, dynamic> map) {
    return PhotoModel(
      id: id,
      imageUrl: map['imageUrl'] ?? '',
      userId: map['userId'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        map['createdAt'] ?? 0,
      ),
    );
  }
}