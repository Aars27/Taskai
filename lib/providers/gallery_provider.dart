import 'package:flutter/foundation.dart';
import '../models/photo_model.dart';
import '../models/album_model.dart';
import '../utils/dummy_data.dart';

class GalleryProvider with ChangeNotifier {
  List<Photo> _photos = [];
  List<Album> _albums = [];

  List<Photo> get photos => _photos;
  List<Album> get albums => _albums;
  List<Photo> get favoritePhotos => _photos.where((p) => p.isFavorite).toList();

  GalleryProvider() {
    _initData();
  }

  void _initData() {
    _photos = DummyData.getDummyPhotos();
    _albums = DummyData.getDummyAlbums(_photos);
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final index = _photos.indexWhere((p) => p.id == id);
    if (index != -1) {
      _photos[index].isFavorite = !_photos[index].isFavorite;
      
      // Update the albums if necessary (since they reference the photo)
      // For simplicity, we assume albums just hold references.
      notifyListeners();
    }
  }

  void deletePhoto(String id) {
    _photos.removeWhere((p) => p.id == id);
    
    // Also remove from albums
    for (var album in _albums) {
      album.photos.removeWhere((p) => p.id == id);
    }
    notifyListeners();
  }
}
