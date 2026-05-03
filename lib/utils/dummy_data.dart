import '../models/photo_model.dart';
import '../models/album_model.dart';

class DummyData {
  static List<Photo> getDummyPhotos() {
    return List.generate(30, (index) {
      final isVertical = index % 3 == 0;
      final width = isVertical ? 800 : 1200;
      final height = isVertical ? 1200 : 800;
      
      return Photo(
        id: 'photo_$index',
        imageUrl: 'https://picsum.photos/$width/$height?random=$index',
        title: 'IMG_${2024 + index}_$index.JPG',
        date: DateTime.now().subtract(Duration(days: index * 2)),
        sizeBytes: 1024 * 1024 * (2 + (index % 5)), // 2MB - 6MB
        isFavorite: index % 7 == 0,
      );
    });
  }

  static List<Album> getDummyAlbums(List<Photo> allPhotos) {
    if (allPhotos.isEmpty) return [];

    return [
      Album(
        id: 'album_1',
        title: 'Camera',
        photos: allPhotos.sublist(0, 10),
        dateModified: DateTime.now(),
      ),
      Album(
        id: 'album_2',
        title: 'Vacation 2023',
        photos: allPhotos.sublist(10, 20),
        dateModified: DateTime.now().subtract(const Duration(days: 30)),
      ),
      Album(
        id: 'album_3',
        title: 'Downloads',
        photos: allPhotos.sublist(20, 25),
        dateModified: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Album(
        id: 'album_4',
        title: 'WhatsApp Images',
        photos: allPhotos.sublist(25),
        dateModified: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }
}
