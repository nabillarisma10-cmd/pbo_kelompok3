class Photo {
  final int id;
  final String title;
  final String imageUrl;
  final DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.createdAt,
  });

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: map['id'] as int,
      title: map['title'] as String,
      imageUrl: map['image_url'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
