import 'photo_model.dart';

class Album {
  final String id;
  final String title;
  final List<Photo> photos;
  final DateTime dateModified;

  Album({
    required this.id,
    required this.title,
    required this.photos,
    required this.dateModified,
  });

  int get photoCount => photos.length;
  
  String get coverImageUrl => photos.isNotEmpty ? photos.first.imageUrl : '';
  String get coverUrl => coverImageUrl;
}
