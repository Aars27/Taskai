import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/gallery_provider.dart';
import '../theme/colors.dart';

class FolderGridScreen extends StatelessWidget {
  const FolderGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GalleryProvider>(
      builder: (context, provider, child) {
        final albums = provider.albums;
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                title: const Text('Albums'),
                pinned: true,
                backgroundColor: AppColors.background.withOpacity(0.5),
                flexibleSpace: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(color: Colors.transparent),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(CupertinoIcons.add),
                    onPressed: () {},
                  ),
                  _buildSortMenu(context),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final album = albums[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: CachedNetworkImageProvider(
                                  album.coverUrl,
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Stack(
                              children: [
                                // Grid of 4 images simulation if it's a folder
                                if (index % 2 == 0) ...[
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(color: Colors.black26),
                                      ),
                                      const SizedBox(width: 2),
                                      Expanded(
                                        child: Container(color: Colors.black26),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(color: Colors.black26),
                                      ),
                                      const SizedBox(width: 2),
                                      Expanded(
                                        child: Container(color: Colors.black26),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          album.title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${album.photoCount}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    );
                  }, childCount: albums.length),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortMenu(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(CupertinoIcons.ellipsis_circle),
      color: AppColors.surface.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'date',
          child: ListTile(
            leading: Icon(CupertinoIcons.checkmark, size: 16),
            title: Text('Sort by Date Modified'),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
        const PopupMenuItem<String>(
          value: 'name',
          child: ListTile(
            title: Text('Sort by Name'),
            contentPadding: EdgeInsets.only(left: 40),
            dense: true,
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem<String>(
          value: 'edit',
          child: ListTile(
            title: Text('Edit Title & Albums'),
            trailing: Icon(CupertinoIcons.chevron_right, size: 16),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
        const PopupMenuItem<String>(
          value: 'delete',
          child: ListTile(
            title: Text(
              'Delete Folder',
              style: TextStyle(color: AppColors.destructive),
            ),
            trailing: Icon(
              CupertinoIcons.trash,
              color: AppColors.destructive,
              size: 16,
            ),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
      ],
    );
  }
}
