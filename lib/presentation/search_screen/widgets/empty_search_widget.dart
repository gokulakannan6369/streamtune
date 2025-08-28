import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptySearchWidget extends StatelessWidget {
  final Function(String) onGenreTap;

  const EmptySearchWidget({
    super.key,
    required this.onGenreTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> genres = [
      {
        "name": "Pop",
        "color": const Color(0xFFFF6B6B),
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "name": "Rock",
        "color": const Color(0xFF4ECDC4),
        "image":
            "https://images.unsplash.com/photo-1498038432885-c6f3f1b912ee?w=300&h=300&fit=crop"
      },
      {
        "name": "Hip-Hop",
        "color": const Color(0xFF45B7D1),
        "image":
            "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=300&h=300&fit=crop"
      },
      {
        "name": "Electronic",
        "color": const Color(0xFF96CEB4),
        "image":
            "https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=300&h=300&fit=crop"
      },
      {
        "name": "Jazz",
        "color": const Color(0xFFFECA57),
        "image":
            "https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?w=300&h=300&fit=crop"
      },
      {
        "name": "Classical",
        "color": const Color(0xFFFF9FF3),
        "image":
            "https://images.unsplash.com/photo-1507838153414-b4b713384a76?w=300&h=300&fit=crop"
      },
      {
        "name": "Country",
        "color": const Color(0xFF54A0FF),
        "image":
            "https://images.unsplash.com/photo-1520637836862-4d197d17c55a?w=300&h=300&fit=crop"
      },
      {
        "name": "R&B",
        "color": const Color(0xFF5F27CD),
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
    ];

    final List<Map<String, String>> suggestions = [
      {"title": "Discover Weekly", "subtitle": "Your weekly music discovery"},
      {"title": "Top Charts", "subtitle": "What's trending now"},
      {"title": "New Releases", "subtitle": "Fresh music for you"},
      {"title": "Mood Playlists", "subtitle": "Music for every feeling"},
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Browse by genre section
          Text(
            'Browse by Genre',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 2.h),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 1.5,
            ),
            itemCount: genres.length,
            itemBuilder: (context, index) {
              final genre = genres[index];
              return GestureDetector(
                onTap: () => onGenreTap(genre['name'] as String),
                child: Container(
                  decoration: BoxDecoration(
                    color: genre['color'] as Color,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Background image
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CustomImageWidget(
                            imageUrl: genre['image'] as String,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Gradient overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                (genre['color'] as Color)
                                    .withValues(alpha: 0.8),
                                (genre['color'] as Color)
                                    .withValues(alpha: 0.6),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Genre name
                      Positioned(
                        bottom: 3.w,
                        left: 3.w,
                        child: Text(
                          genre['name'] as String,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            shadows: [
                              const Shadow(
                                offset: Offset(0, 1),
                                blurRadius: 3,
                                color: Colors.black26,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 4.h),

          // Discover music section
          Text(
            'Discover Music',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 2.h),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: suggestions.length,
            itemBuilder: (context, index) {
              final suggestion = suggestions[index];
              return Container(
                margin: EdgeInsets.only(bottom: 2.h),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomIconWidget(
                      iconName: _getIconForSuggestion(suggestion['title']!),
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                  ),
                  title: Text(
                    suggestion['title']!,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    suggestion['subtitle']!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  trailing: CustomIconWidget(
                    iconName: 'arrow_forward_ios',
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    size: 16,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Opening ${suggestion['title']}')),
                    );
                  },
                ),
              );
            },
          ),

          SizedBox(height: 4.h),

          // Search tips
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'lightbulb_outline',
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Search Tips',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                _buildSearchTip(
                    context, 'Try searching for artists, songs, or albums'),
                _buildSearchTip(
                    context, 'Use voice search for hands-free discovery'),
                _buildSearchTip(
                    context, 'Camera search can identify playing songs'),
                _buildSearchTip(
                    context, 'Browse genres to find new music styles'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchTip(BuildContext context, String tip) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 0.5.h, right: 2.w),
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              tip,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getIconForSuggestion(String title) {
    switch (title) {
      case 'Discover Weekly':
        return 'explore';
      case 'Top Charts':
        return 'trending_up';
      case 'New Releases':
        return 'new_releases';
      case 'Mood Playlists':
        return 'mood';
      default:
        return 'music_note';
    }
  }
}
