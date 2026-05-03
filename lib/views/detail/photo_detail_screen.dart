import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:ui';
import '../../providers/gallery_provider.dart';
import '../../models/photo_model.dart';
import '../../widgets/glass_container.dart';

class PhotoDetailScreen extends StatefulWidget {
  final String initialPhotoId;

  const PhotoDetailScreen({super.key, required this.initialPhotoId});

  @override
  State<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends State<PhotoDetailScreen> with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late int _currentIndex;
  bool _showUI = true;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<GalleryProvider>(context, listen: false);
    _currentIndex = provider.photos.indexWhere((p) => p.id == widget.initialPhotoId);
    // Fallback if not found
    if (_currentIndex == -1) _currentIndex = 0;
    
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleUI() {
    setState(() {
      _showUI = !_showUI;
    });
  }

  void _confirmDelete(BuildContext context, Photo photo) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Delete Photo', style: TextStyle(color: Colors.white)),
          content: const Text(
            'Are you sure you want to delete this photo?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.blueAccent)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _deletePhoto(photo);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        );
      },
    );
  }

  void _deletePhoto(Photo photo) {
    final provider = Provider.of<GalleryProvider>(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    
    // Simple mock deletion with animation: pop back then delete
    Navigator.of(context).pop();
    
    // We delay the actual deletion to let the pop transition happen, or just delete it
    Future.delayed(const Duration(milliseconds: 300), () {
      provider.deletePhoto(photo.id);
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Photo deleted'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  void _showInfoPanel(BuildContext context, Photo photo) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassContainer(
          borderRadius: 24,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          color: Colors.black.withOpacity(0.6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              _buildInfoRow(Icons.image, 'File name', photo.title),
              const SizedBox(height: 12),
              _buildInfoRow(Icons.calendar_today, 'Date', 
                '${photo.date.day}/${photo.date.month}/${photo.date.year}'),
              const SizedBox(height: 12),
              _buildInfoRow(Icons.data_usage, 'Size', 
                '${(photo.sizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB'),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 20),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 16),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GalleryProvider>(
      builder: (context, provider, child) {
        final photos = provider.photos;
        if (photos.isEmpty) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: Text('No photos available', style: TextStyle(color: Colors.white))),
          );
        }

        // Adjust index if photos were deleted
        if (_currentIndex >= photos.length) {
          _currentIndex = photos.length - 1;
        }
        final currentPhoto = photos[_currentIndex];

        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              GestureDetector(
                onTap: _toggleUI,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemCount: photos.length,
                  itemBuilder: (context, index) {
                    final photo = photos[index];
                    return Hero(
                      tag: 'photo_${photo.id}',
                      child: InteractiveViewer(
                        minScale: 1.0,
                        maxScale: 4.0,
                        child: CachedNetworkImage(
                          imageUrl: photo.imageUrl,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(color: Colors.white30),
                          ),
                          errorWidget: (context, url, error) => const Icon(Icons.error, color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              // Top Overlay
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                top: _showUI ? 0 : -100,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 8,
                    bottom: 16,
                    left: 8,
                    right: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const Spacer(),
                      Text(
                        '${currentPhoto.date.day}/${currentPhoto.date.month}/${currentPhoto.date.year}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.info_outline, color: Colors.white),
                        onPressed: () => _showInfoPanel(context, currentPhoto),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Overlay
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                bottom: _showUI ? 0 : -100,
                left: 0,
                right: 0,
                child: GlassContainer(
                  borderRadius: 0,
                  blur: 20,
                  color: Colors.black.withOpacity(0.3),
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + 8,
                    top: 16,
                    left: 24,
                    right: 24,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.white),
                        onPressed: () {
                          // Dummy share action
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sharing photo...')),
                          );
                        },
                      ),
                      IconButton(
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                          child: Icon(
                            currentPhoto.isFavorite ? Icons.favorite : Icons.favorite_border,
                            key: ValueKey(currentPhoto.isFavorite),
                            color: currentPhoto.isFavorite ? Colors.redAccent : Colors.white,
                            size: 28,
                          ),
                        ),
                        onPressed: () {
                          provider.toggleFavorite(currentPhoto.id);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.white),
                        onPressed: () => _confirmDelete(context, currentPhoto),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
