import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/floating_play_button_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/made_for_you_widget.dart';
import './widgets/new_releases_widget.dart';
import './widgets/recently_played_widget.dart';
import './widgets/trending_now_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isRefreshing = false;
  bool _isPlaying = false;
  String? _currentSong;
  String? _currentArtist;

  // Mock data for recently played
  final List<Map<String, dynamic>> _recentlyPlayedData = [
    {
      "id": 1,
      "title": "Blinding Lights",
      "artist": "The Weeknd",
      "artwork":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop",
      "duration": "3:20",
      "isLiked": true,
    },
    {
      "id": 2,
      "title": "Watermelon Sugar",
      "artist": "Harry Styles",
      "artwork":
          "https://images.pexels.com/photos/1763075/pexels-photo-1763075.jpeg?w=400&h=400&fit=crop",
      "duration": "2:54",
      "isLiked": false,
    },
    {
      "id": 3,
      "title": "Levitating",
      "artist": "Dua Lipa",
      "artwork":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_1280.jpg?w=400&h=400&fit=crop",
      "duration": "3:23",
      "isLiked": true,
    },
    {
      "id": 4,
      "title": "Good 4 U",
      "artist": "Olivia Rodrigo",
      "artwork":
          "https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400&h=400&fit=crop",
      "duration": "2:58",
      "isLiked": false,
    },
  ];

  // Mock data for made for you playlists
  final List<Map<String, dynamic>> _madeForYouData = [
    {
      "id": 1,
      "title": "Daily Mix 1",
      "artist": "Your top songs with The Weeknd, Dua Lipa and more",
      "artwork":
          "https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg?w=400&h=400&fit=crop",
      "type": "playlist",
      "songCount": 50,
    },
    {
      "id": 2,
      "title": "Discover Weekly",
      "artist": "Your weekly mixtape of fresh music",
      "artwork":
          "https://images.pixabay.com/photo/2017/08/06/12/06/people-2591874_1280.jpg?w=400&h=400&fit=crop",
      "type": "playlist",
      "songCount": 30,
    },
    {
      "id": 3,
      "title": "Release Radar",
      "artist": "Catch all the latest music from artists you follow",
      "artwork":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=400&fit=crop",
      "type": "playlist",
      "songCount": 25,
    },
  ];

  // Mock data for new releases
  final List<Map<String, dynamic>> _newReleasesData = [
    {
      "id": 1,
      "title": "Anti-Hero",
      "artist": "Taylor Swift",
      "artwork":
          "https://images.pexels.com/photos/1699161/pexels-photo-1699161.jpeg?w=400&h=400&fit=crop",
      "releaseDate": "2025-01-28",
      "duration": "3:20",
    },
    {
      "id": 2,
      "title": "As It Was",
      "artist": "Harry Styles",
      "artwork":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_1280.jpg?w=400&h=400&fit=crop",
      "releaseDate": "2025-01-25",
      "duration": "2:47",
    },
    {
      "id": 3,
      "title": "Heat Waves",
      "artist": "Glass Animals",
      "artwork":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop",
      "releaseDate": "2025-01-22",
      "duration": "3:58",
    },
    {
      "id": 4,
      "title": "Stay",
      "artist": "The Kid LAROI & Justin Bieber",
      "artwork":
          "https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg?w=400&h=400&fit=crop",
      "releaseDate": "2025-01-20",
      "duration": "2:21",
    },
  ];

  // Mock data for trending songs
  final List<Map<String, dynamic>> _trendingData = [
    {
      "id": 1,
      "title": "Flowers",
      "artist": "Miley Cyrus",
      "artwork":
          "https://images.pixabay.com/photo/2017/08/06/12/06/people-2591874_1280.jpg?w=400&h=400&fit=crop",
      "streams": "1.2B",
      "trend": "up",
    },
    {
      "id": 2,
      "title": "Unholy",
      "artist": "Sam Smith ft. Kim Petras",
      "artwork":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=400&fit=crop",
      "streams": "980M",
      "trend": "up",
    },
    {
      "id": 3,
      "title": "Calm Down",
      "artist": "Rema & Selena Gomez",
      "artwork":
          "https://images.pexels.com/photos/1699161/pexels-photo-1699161.jpeg?w=400&h=400&fit=crop",
      "streams": "850M",
      "trend": "stable",
    },
    {
      "id": 4,
      "title": "Shivers",
      "artist": "Ed Sheeran",
      "artwork":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_1280.jpg?w=400&h=400&fit=crop",
      "streams": "720M",
      "trend": "down",
    },
    {
      "id": 5,
      "title": "Bad Habit",
      "artist": "Steve Lacy",
      "artwork":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop",
      "streams": "650M",
      "trend": "up",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            RefreshIndicator(
              onRefresh: _handleRefresh,
              color: theme.colorScheme.primary,
              child: CustomScrollView(
                slivers: [
                  // Sticky header
                  SliverAppBar(
                    floating: true,
                    pinned: true,
                    elevation: 0,
                    backgroundColor: theme.scaffoldBackgroundColor,
                    automaticallyImplyLeading: false,
                    flexibleSpace: GreetingHeaderWidget(
                      onNotificationTap: _handleNotificationTap,
                      onSettingsTap: _handleSettingsTap,
                    ),
                  ),
                  // Main content
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 2.h),
                        // Recently Played Section
                        RecentlyPlayedWidget(
                          recentlyPlayedData: _recentlyPlayedData,
                          onMusicTap: _handleMusicTap,
                          onPlayTap: _handlePlayTap,
                          onLongPress: _handleLongPress,
                        ),
                        SizedBox(height: 4.h),
                        // Made for You Section
                        MadeForYouWidget(
                          madeForYouData: _madeForYouData,
                          onMusicTap: _handleMusicTap,
                          onPlayTap: _handlePlayTap,
                          onLongPress: _handleLongPress,
                        ),
                        SizedBox(height: 4.h),
                        // New Releases Section
                        NewReleasesWidget(
                          newReleasesData: _newReleasesData,
                          onMusicTap: _handleMusicTap,
                          onPlayTap: _handlePlayTap,
                          onLongPress: _handleLongPress,
                        ),
                        SizedBox(height: 4.h),
                        // Trending Now Section
                        TrendingNowWidget(
                          trendingData: _trendingData,
                          onMusicTap: _handleMusicTap,
                          onPlayTap: _handlePlayTap,
                          onLongPress: _handleLongPress,
                        ),
                        SizedBox(
                            height: 20.h), // Bottom padding for floating button
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Floating play button
            FloatingPlayButtonWidget(
              isVisible: _currentSong != null,
              isPlaying: _isPlaying,
              currentSong: _currentSong,
              currentArtist: _currentArtist,
              onTap: _handleFloatingButtonTap,
              onPlayPause: _handlePlayPause,
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: 0,
        showNowPlaying: _currentSong != null,
        currentSong: _currentSong,
        currentArtist: _currentArtist,
        isPlaying: _isPlaying,
        onPlayPause: _handlePlayPause,
        onNext: _handleNext,
        onTap: _handleBottomNavTap,
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Music recommendations updated'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _handleNotificationTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notifications opened'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleSettingsTap() {
    Navigator.pushNamed(context, '/settings-screen');
  }

  void _handleMusicTap(Map<String, dynamic> musicData) {
    Navigator.pushNamed(context, '/now-playing-screen');
  }

  void _handlePlayTap(Map<String, dynamic> musicData) {
    setState(() {
      _currentSong = (musicData["title"] as String?) ?? "Unknown Title";
      _currentArtist = (musicData["artist"] as String?) ?? "Unknown Artist";
      _isPlaying = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Now playing: ${_currentSong} by ${_currentArtist}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleLongPress(Map<String, dynamic> musicData) {
    _showContextMenu(musicData);
  }

  void _handleFloatingButtonTap() {
    Navigator.pushNamed(context, '/now-playing-screen');
  }

  void _handlePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _handleNext() {
    // Simulate next song
    final nextSongs = [
      {"title": "Next Song 1", "artist": "Artist 1"},
      {"title": "Next Song 2", "artist": "Artist 2"},
      {"title": "Next Song 3", "artist": "Artist 3"},
    ];

    final randomNext = (nextSongs..shuffle()).first;

    setState(() {
      _currentSong = randomNext["title"] ?? "Unknown Title";
      _currentArtist = randomNext["artist"] ?? "Unknown Artist";
      _isPlaying = true;
    });
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, '/search-screen');
        break;
      case 2:
        // Library - placeholder
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Library feature coming soon'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;
      case 3:
        Navigator.pushNamed(context, '/settings-screen');
        break;
    }
  }

  void _showContextMenu(Map<String, dynamic> musicData) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 3.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Song info header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CustomImageWidget(
                      imageUrl: (musicData["artwork"] as String?) ??
                          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop",
                      width: 12.w,
                      height: 12.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (musicData["title"] as String?) ?? "Unknown Title",
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          (musicData["artist"] as String?) ?? "Unknown Artist",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.6),
                                  ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Context menu options
            _buildContextMenuItem(
              context,
              'Play Next',
              'queue_music',
              () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to play next')),
                );
              },
            ),
            _buildContextMenuItem(
              context,
              'Add to Queue',
              'playlist_add',
              () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to queue')),
                );
              },
            ),
            _buildContextMenuItem(
              context,
              'Add to Playlist',
              'playlist_add_circle',
              () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add to playlist')),
                );
              },
            ),
            _buildContextMenuItem(
              context,
              'Share',
              'share',
              () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Share functionality')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContextMenuItem(
    BuildContext context,
    String title,
    String iconName,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return ListTile(
      leading: CustomIconWidget(
        iconName: iconName,
        color: theme.colorScheme.onSurface,
        size: 24,
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge,
      ),
      onTap: onTap,
    );
  }
}
