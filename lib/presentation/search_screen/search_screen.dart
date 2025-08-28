import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/camera_search_widget.dart';
import './widgets/empty_search_widget.dart';
import './widgets/recent_searches_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/search_results_widget.dart';
import './widgets/trending_searches_widget.dart';
import './widgets/voice_search_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _recentSearches = [
    'Taylor Swift',
    'The Weeknd',
    'Billie Eilish',
    'Drake',
    'Ariana Grande',
  ];

  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  bool _showVoiceSearch = false;
  bool _showCameraSearch = false;
  String _currentQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query != _currentQuery) {
      setState(() {
        _currentQuery = query;
        _isSearching = query.isNotEmpty;
      });

      if (query.isNotEmpty) {
        _performSearch(query);
      } else {
        setState(() {
          _searchResults.clear();
        });
      }
    }
  }

  void _performSearch(String query) {
    // Add to recent searches if not already present
    if (!_recentSearches.contains(query)) {
      setState(() {
        _recentSearches.insert(0, query);
        if (_recentSearches.length > 10) {
          _recentSearches = _recentSearches.take(10).toList();
        }
      });
    }

    // Mock search results
    final List<Map<String, dynamic>> mockResults = [
// Songs
      {
        "type": "song",
        "title": "Anti-Hero",
        "artist": "Taylor Swift",
        "duration": "3:20",
        "explicit": false,
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "song",
        "title": "Flowers",
        "artist": "Miley Cyrus",
        "duration": "3:20",
        "explicit": false,
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
      {
        "type": "song",
        "title": "Unholy",
        "artist": "Sam Smith ft. Kim Petras",
        "duration": "2:36",
        "explicit": true,
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "song",
        "title": "As It Was",
        "artist": "Harry Styles",
        "duration": "2:47",
        "explicit": false,
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
      {
        "type": "song",
        "title": "Bad Habit",
        "artist": "Steve Lacy",
        "duration": "3:51",
        "explicit": true,
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },

// Artists
      {
        "type": "artist",
        "name": "Taylor Swift",
        "followers": "92.1M",
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "artist",
        "name": "The Weeknd",
        "followers": "87.6M",
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
      {
        "type": "artist",
        "name": "Billie Eilish",
        "followers": "73.2M",
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "artist",
        "name": "Drake",
        "followers": "85.4M",
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },

// Albums
      {
        "type": "album",
        "title": "Midnights",
        "artist": "Taylor Swift",
        "year": "2022",
        "tracks": "13",
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "album",
        "title": "Dawn FM",
        "artist": "The Weeknd",
        "year": "2022",
        "tracks": "16",
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
      {
        "type": "album",
        "title": "Happier Than Ever",
        "artist": "Billie Eilish",
        "year": "2021",
        "tracks": "16",
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },

// Playlists
      {
        "type": "playlist",
        "title": "Today's Top Hits",
        "creator": "Spotify",
        "tracks": "50",
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
      {
        "type": "playlist",
        "title": "RapCaviar",
        "creator": "Spotify",
        "tracks": "65",
        "image":
            "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop"
      },
      {
        "type": "playlist",
        "title": "Pop Rising",
        "creator": "Spotify",
        "tracks": "80",
        "image":
            "https://images.unsplash.com/photo-1471478331149-c72f17e33c73?w=300&h=300&fit=crop"
      },
    ];

    // Filter results based on query
    final filteredResults = mockResults.where((item) {
      final searchQuery = query.toLowerCase();
      switch (item['type']) {
        case 'song':
          return (item['title'] as String)
                  .toLowerCase()
                  .contains(searchQuery) ||
              (item['artist'] as String).toLowerCase().contains(searchQuery);
        case 'artist':
          return (item['name'] as String).toLowerCase().contains(searchQuery);
        case 'album':
          return (item['title'] as String)
                  .toLowerCase()
                  .contains(searchQuery) ||
              (item['artist'] as String).toLowerCase().contains(searchQuery);
        case 'playlist':
          return (item['title'] as String)
                  .toLowerCase()
                  .contains(searchQuery) ||
              (item['creator'] as String).toLowerCase().contains(searchQuery);
        default:
          return false;
      }
    }).toList();

    setState(() {
      _searchResults = filteredResults;
    });
  }

  void _onTrendingTap(String query) {
    _searchController.text = query;
    _performSearch(query);
  }

  void _onRecentTap(String query) {
    _searchController.text = query;
    _performSearch(query);
  }

  void _onGenreTap(String genre) {
    _searchController.text = genre;
    _performSearch(genre);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _currentQuery = '';
      _isSearching = false;
      _searchResults.clear();
    });
  }

  void _clearRecentSearches() {
    setState(() {
      _recentSearches.clear();
    });
  }

  void _showVoiceSearchDialog() {
    setState(() {
      _showVoiceSearch = true;
    });
  }

  void _hideVoiceSearchDialog() {
    setState(() {
      _showVoiceSearch = false;
    });
  }

  void _onVoiceResult(String result) {
    _searchController.text = result;
    _performSearch(result);
  }

  void _showCameraSearchDialog() {
    setState(() {
      _showCameraSearch = true;
    });
  }

  void _hideCameraSearchDialog() {
    setState(() {
      _showCameraSearch = false;
    });
  }

  void _onSongIdentified(String result) {
    _searchController.text = result;
    _performSearch(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Search bar
                SearchBarWidget(
                  controller: _searchController,
                  onChanged: (value) {}, // Handled by listener
                  onVoiceSearch: _showVoiceSearchDialog,
                  onCameraSearch: _showCameraSearchDialog,
                  onClear: _clearSearch,
                ),

                // Content
                Expanded(
                  child: _isSearching && _searchResults.isNotEmpty
                      ? SearchResultsWidget(
                          query: _currentQuery,
                          searchResults: _searchResults,
                        )
                      : _isSearching && _searchResults.isEmpty
                          ? _buildNoResults(context)
                          : _buildDefaultContent(context),
                ),
              ],
            ),
          ),

          // Voice search overlay
          if (_showVoiceSearch)
            VoiceSearchWidget(
              onVoiceResult: _onVoiceResult,
              onClose: _hideVoiceSearchDialog,
            ),

          // Camera search overlay
          if (_showCameraSearch)
            CameraSearchWidget(
              onSongIdentified: _onSongIdentified,
              onClose: _hideCameraSearchDialog,
            ),
        ],
      ),
    );
  }

  Widget _buildDefaultContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Trending searches
          TrendingSearchesWidget(
            onTrendingTap: _onTrendingTap,
          ),

          SizedBox(height: 2.h),

          // Recent searches
          RecentSearchesWidget(
            recentSearches: _recentSearches,
            onRecentTap: _onRecentTap,
            onClearAll: _clearRecentSearches,
          ),

          SizedBox(height: 2.h),

          // Empty search content
          EmptySearchWidget(
            onGenreTap: _onGenreTap,
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              size: 64,
            ),
            SizedBox(height: 3.h),
            Text(
              'No results found',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Try searching for something else or check your spelling',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSuggestionButton(
                  context,
                  'Try Voice Search',
                  'mic',
                  _showVoiceSearchDialog,
                ),
                _buildSuggestionButton(
                  context,
                  'Browse Genres',
                  'library_music',
                  () => _onGenreTap('Pop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestionButton(
    BuildContext context,
    String text,
    String iconName,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: theme.colorScheme.primary,
              size: 24,
            ),
            SizedBox(height: 1.h),
            Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
