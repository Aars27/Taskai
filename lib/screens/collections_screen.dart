import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'folder_grid_screen.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Collections'),
            floating: true,
            snap: true,
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(
                icon: const Icon(CupertinoIcons.ellipsis_circle),
                onPressed: () {},
              ),
              const Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/100?img=5'), // Dummy user
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(20),
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Syncing Paused 9 Items',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildCollectionSection(context, 'Memories'),
                _buildCollectionSection(context, 'Pinned'),
                _buildCollectionSection(context, 'Featured Photos'),
                _buildCollectionSection(context, 'People & Pets', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const FolderGridScreen()));
                }),
                _buildCollectionSection(context, 'Albums', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const FolderGridScreen()));
                }),
                _buildCollectionSection(context, 'Utilities'),
                const SizedBox(height: 100), // Space for bottom nav
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionSection(BuildContext context, String title, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.white12, width: 1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                const Icon(CupertinoIcons.chevron_right, size: 16, color: Colors.white54),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white10,
                shape: BoxShape.circle,
              ),
              child: const Icon(CupertinoIcons.chevron_down, size: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
