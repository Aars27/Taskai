import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../providers/gallery_provider.dart';
import '../../models/album_model.dart';
import '../../widgets/glass_container.dart';

class AlbumsScreen extends StatelessWidget {
  const AlbumsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Consumer<GalleryProvider>(
          builder: (context, provider, child) {
            final albums = provider.albums;
            
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.black.withOpacity(0.8),
                  floating: true,
                  pinned: true,
                  title: const Text(
                    'Albums',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  actions: [
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.sort),
                      color: Colors.grey[900],
                      onSelected: (value) {
                        // Dummy sort action
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Sorted by $value')),
                        );
                      },
                      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                          value: 'Date Modified',
                          child: Text('Date Modified', style: TextStyle(color: Colors.white)),
                        ),
                        const PopupMenuItem<String>(
                          value: 'Name',
                          child: Text('Name', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(16.0),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final album = albums[index];
                        return _buildAlbumItem(context, album);
                      },
                      childCount: albums.length,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildAlbumItem(BuildContext context, Album album) {
    return GestureDetector(
      onTap: () {
        // Dummy action for opening album
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opened ${album.title}')),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (album.coverImageUrl.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: album.coverImageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: Colors.grey[900]),
                      errorWidget: (context, url, error) => Container(color: Colors.grey[900]),
                    )
                  else
                    Container(
                      color: Colors.grey[900],
                      child: const Icon(Icons.photo_library, color: Colors.white54, size: 40),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_horiz, color: Colors.white),
                      color: Colors.grey[900],
                      onSelected: (value) {
                         ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$value ${album.title}')),
                        );
                      },
                      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                          value: 'Edit',
                          child: Text('Edit Album', style: TextStyle(color: Colors.white)),
                        ),
                        const PopupMenuItem<String>(
                          value: 'Delete',
                          child: Text('Delete Album', style: TextStyle(color: Colors.redAccent)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            album.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '${album.photoCount} photos',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
