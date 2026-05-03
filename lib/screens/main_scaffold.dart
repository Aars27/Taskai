import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../widgets/glass_container.dart';
import '../theme/colors.dart';

// Placeholders for screens
import 'library_screen.dart';
import 'collections_screen.dart';
import 'map_screen.dart';
import 'ai_memory_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const LibraryScreen(),
    const CollectionsScreen(), // "For You" / Collections
    const MapScreen(),
    const AIMemoryScreen(), // Search / AI Memory
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Important for floating nav bar
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.only(left: 32, right: 32, bottom: 32),
      child: GlassContainer(
        borderRadius: 30,
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(CupertinoIcons.photo_on_rectangle, 0),
            _buildNavItem(CupertinoIcons.square_stack_3d_up, 1),
            _buildNavItem(CupertinoIcons.map, 2),
            _buildNavItem(CupertinoIcons.search, 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppColors.accent : AppColors.textSecondary,
          size: 24,
        ),
      ),
    );
  }
}
