class Photo {
  final String id;
  final String imageUrl;
  String get url => imageUrl;
  final String title;
  final DateTime date;
  final int sizeBytes;
  bool isFavorite;
  final List<String> faceUrls;
  final String? location;

  Photo({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.date,
    required this.sizeBytes,
    this.isFavorite = false,
    this.faceUrls = const [],
    this.location,
  });

  Photo copyWith({
    String? id,
    String? imageUrl,
    String? title,
    DateTime? date,
    int? sizeBytes,
    bool? isFavorite,
  }) {
    return Photo(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      date: date ?? this.date,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

typedef PhotoModel = Photo;

