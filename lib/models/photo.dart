class Photo {
  final String id;
  final String imageUrl;
  bool isLiked;

  Photo({required this.id, required this.imageUrl, this.isLiked = false});

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      imageUrl: json['imageUrl'],
      isLiked: json['isLiked'] ?? false,
    );
  }
}
