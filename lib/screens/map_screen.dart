import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../widgets/glass_container.dart';
import '../theme/colors.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Background Map (Static Image for UI purposes)
          Positioned.fill(
            child: InteractiveViewer(
              minScale: 1.0,
              maxScale: 5.0,
              child: Image.network(
                'https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=1200&q=80',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Map Overlay Content
          SafeArea(
            child: Column(
              children: [
                // Top Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlassContainer(
                        width: 40,
                        height: 40,
                        shape: BoxShape.circle,
                        child: const Icon(
                          CupertinoIcons.back,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      Text(
                        'Map',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 40), // Balance the back button
                    ],
                  ),
                ),

                const Spacer(),

                // Floating Blur Cards and Search
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.bottomCenter,
                    children: [
                      // Suggestions dropdown (simulated)
                      Positioned(
                        bottom: 70,
                        left: 0,
                        child: GlassContainer(
                          width: 200,
                          borderRadius: 20,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildSuggestionItem('Apple'),
                              _buildSuggestionItem('App Logos'),
                              _buildSuggestionItem('Apple Watch'),
                            ],
                          ),
                        ),
                      ),

                      // Result Card 1
                      Positioned(
                        bottom: 120,
                        right: 0,
                        child: _buildResultCard(
                          'https://images.unsplash.com/photo-1682687982501-1e58f813f228',
                          '472',
                        ),
                      ),

                      // Result Card 2
                      Positioned(
                        bottom: 40,
                        right: 80,
                        child: _buildResultCard(
                          'https://images.unsplash.com/photo-1682687220063-4742bd7fd538',
                          '26,712',
                          opacity: 0.7,
                        ),
                      ),

                      // Search Bar
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              height: 50,
                              borderRadius: 25,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: const Center(
                                child: TextField(
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Search map...',
                                    hintStyle: TextStyle(color: Colors.white54),
                                    border: InputBorder.none,
                                    isCollapsed: true,
                                  ),
                                  cursorColor: AppColors.accent,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GlassContainer(
                            width: 50,
                            height: 50,
                            shape: BoxShape.circle,
                            child: const Icon(
                              CupertinoIcons.xmark,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 120,
                ), // Space for bottom nav and keyboard
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 15),
      ),
    );
  }

  Widget _buildResultCard(
    String imageUrl,
    String count, {
    double opacity = 1.0,
  }) {
    return Opacity(
      opacity: opacity,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white, width: 2),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                shadows: [Shadow(color: Colors.black, blurRadius: 4)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
