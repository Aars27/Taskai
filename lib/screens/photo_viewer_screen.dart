import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/photo_model.dart';
import '../widgets/glass_container.dart';
import '../theme/colors.dart';
import 'photo_detail_screen.dart';

class PhotoViewerScreen extends StatefulWidget {
  final PhotoModel photo;
  final List<PhotoModel> allPhotos;

  const PhotoViewerScreen({
    super.key,
    required this.photo,
    required this.allPhotos,
  });

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  late PageController _pageController;
  late int _currentIndex;
  bool _showUI = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.allPhotos.indexWhere((p) => p.id == widget.photo.id);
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

  @override
  Widget build(BuildContext context) {
    final currentPhoto = widget.allPhotos[_currentIndex];
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Photo Pager
          GestureDetector(
            onTap: _toggleUI,
            onVerticalDragEnd: (details) {
              if (details.primaryVelocity! < -500) {
                // Swipe up
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => 
                      PhotoDetailScreen(photo: currentPhoto),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 1),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                        child: child,
                      );
                    },
                  ),
                );
              } else if (details.primaryVelocity! > 500) {
                // Swipe down to dismiss
                Navigator.pop(context);
              }
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.allPhotos.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final photo = widget.allPhotos[index];
                return Hero(
                  tag: photo.id,
                  child: CachedNetworkImage(
                    imageUrl: photo.url,
                    fit: BoxFit.contain,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
                  ),
                );
              },
            ),
          ),

          // Top Overlay (Back & Date)
          AnimatedOpacity(
            opacity: _showUI ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Align(
              alignment: Alignment.topCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildGlassButton(
                        icon: CupertinoIcons.back,
                        onTap: () => Navigator.pop(context),
                      ),
                      GlassContainer(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        borderRadius: 20,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Home',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${currentPhoto.date.day}/${currentPhoto.date.month}/${currentPhoto.date.year} • ${currentPhoto.date.hour}:${currentPhoto.date.minute}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      _buildGlassButton(
                        icon: CupertinoIcons.ellipsis,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Bottom Overlay
          AnimatedOpacity(
            opacity: _showUI ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Thumbnail Slider
                    SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.allPhotos.length,
                        itemBuilder: (context, index) {
                          final photo = widget.allPhotos[index];
                          final isSelected = index == _currentIndex;
                          return GestureDetector(
                            onTap: () {
                              _pageController.animateToPage(
                                index,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: isSelected ? 40 : 35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
                                image: DecorationImage(
                                  image: CachedNetworkImageProvider(photo.url),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Action Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildActionButton(CupertinoIcons.share),
                          GlassContainer(
                            height: 44,
                            borderRadius: 22,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildActionButton(currentPhoto.isFavorite ? CupertinoIcons.heart_fill : CupertinoIcons.heart),
                                Container(width: 1, height: 24, color: Colors.white24),
                                _buildActionButton(CupertinoIcons.square_on_square),
                                Container(width: 1, height: 24, color: Colors.white24),
                                _buildActionButton(CupertinoIcons.info),
                              ],
                            ),
                          ),
                          _buildActionButton(CupertinoIcons.trash, color: AppColors.destructive),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        width: 40,
        height: 40,
        shape: BoxShape.circle,
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, {Color color = Colors.white}) {
    return IconButton(
      icon: Icon(icon, color: color, size: 22),
      onPressed: () {},
    );
  }
}
