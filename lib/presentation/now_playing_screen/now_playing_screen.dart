import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/album_artwork_widget.dart';
import './widgets/bottom_actions_widget.dart';
import './widgets/lyrics_panel_widget.dart';
import './widgets/playback_controls_widget.dart';
import './widgets/progress_slider_widget.dart';
import './widgets/song_info_widget.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen>
    with TickerProviderStateMixin {
  // Mock data for current playing song
  final Map<String, dynamic> currentSong = {
    "id": 1,
    "title": "Blinding Lights",
    "artist": "The Weeknd",
    "album": "After Hours",
    "duration": 200000, // 3:20 in milliseconds
    "albumArt":
        "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=500&h=500&fit=crop",
    "isFavorite": true,
    "hasLyrics": true,
  };

  // Mock lyrics data
  final List<Map<String, dynamic>> mockLyrics = [
    {"startTime": 0, "endTime": 5000, "text": "Yeah, I've been tryna call"},
    {
      "startTime": 5000,
      "endTime": 10000,
      "text": "I've been on my own for long enough"
    },
    {
      "startTime": 10000,
      "endTime": 15000,
      "text": "Maybe you can show me how to love, maybe"
    },
    {
      "startTime": 15000,
      "endTime": 20000,
      "text": "I feel like I'm just missing something when you're gone"
    },
    {
      "startTime": 20000,
      "endTime": 25000,
      "text": "But I feel like I'm just missing something when you're gone"
    },
    {
      "startTime": 25000,
      "endTime": 30000,
      "text": "But I feel like I'm just missing something when you're gone"
    },
    {
      "startTime": 30000,
      "endTime": 35000,
      "text": "But I feel like I'm just missing something when you're gone"
    },
    {
      "startTime": 35000,
      "endTime": 40000,
      "text": "But I feel like I'm just missing something when you're gone"
    },
  ];

  // Playback state
  bool _isPlaying = true;
  bool _isShuffled = false;
  int _repeatMode = 0; // 0: off, 1: all, 2: one
  bool _isFavorite = true;
  bool _isBuffering = false;
  bool _showLyrics = false;

  // Progress tracking
  Duration _currentPosition = const Duration(seconds: 45);
  late Duration _totalDuration;

  // Animation controllers
  late AnimationController _backgroundController;
  late Animation<Color?> _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _totalDuration = Duration(milliseconds: currentSong['duration'] as int);
    _isFavorite = currentSong['isFavorite'] as bool;

    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat(reverse: true);

    _backgroundAnimation = ColorTween(
      begin: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
      end: AppTheme.lightTheme.colorScheme.secondary.withValues(alpha: 0.1),
    ).animate(_backgroundController);

    // Simulate progress updates
    _startProgressTimer();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  void _startProgressTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _isPlaying) {
        setState(() {
          _currentPosition = Duration(
            milliseconds: (_currentPosition.inMilliseconds + 1000)
                .clamp(0, _totalDuration.inMilliseconds),
          );
        });
        _startProgressTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _backgroundAnimation.value ??
                      theme.colorScheme.primary.withValues(alpha: 0.1),
                  theme.scaffoldBackgroundColor,
                ],
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  // Main content
                  Column(
                    children: [
                      // App bar
                      _buildAppBar(context),

                      SizedBox(height: 2.h),

                      // Album artwork
                      AlbumArtworkWidget(
                        albumArtUrl: currentSong['albumArt'] as String?,
                        songTitle: currentSong['title'] as String,
                        artistName: currentSong['artist'] as String,
                        onSwipeLeft: _nextTrack,
                        onSwipeRight: _previousTrack,
                        onTap: _toggleLyrics,
                      ),

                      SizedBox(height: 3.h),

                      // Song information
                      SongInfoWidget(
                        songTitle: currentSong['title'] as String,
                        artistName: currentSong['artist'] as String,
                        albumName: currentSong['album'] as String?,
                        isFavorite: _isFavorite,
                        onFavoriteToggle: _toggleFavorite,
                      ),

                      SizedBox(height: 2.h),

                      // Progress slider
                      ProgressSliderWidget(
                        currentPosition: _currentPosition,
                        totalDuration: _totalDuration,
                        isBuffering: _isBuffering,
                        onSeek: _seekTo,
                      ),

                      SizedBox(height: 2.h),

                      // Playback controls
                      PlaybackControlsWidget(
                        isPlaying: _isPlaying,
                        isShuffled: _isShuffled,
                        repeatMode: _repeatMode,
                        onPrevious: _previousTrack,
                        onPlayPause: _togglePlayPause,
                        onNext: _nextTrack,
                        onShuffle: _toggleShuffle,
                        onRepeat: _toggleRepeat,
                      ),

                      const Spacer(),

                      // Bottom actions
                      BottomActionsWidget(
                        hasLyrics: currentSong['hasLyrics'] as bool,
                        onQueue: _showQueue,
                        onShare: _shareTrack,
                        onLyrics: _toggleLyrics,
                        onMore: _showMoreOptions,
                      ),

                      SizedBox(height: 2.h),
                    ],
                  ),

                  // Lyrics panel
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: LyricsPanelWidget(
                      isVisible: _showLyrics,
                      lyrics: mockLyrics,
                      currentPosition: _currentPosition,
                      onClose: () => setState(() => _showLyrics = false),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'keyboard_arrow_down',
                color: theme.colorScheme.onSurface,
                size: 6.w,
              ),
            ),
          ),
          Column(
            children: [
              Text(
                'Now Playing',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'From ${currentSong['album']}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: _showMoreOptions,
            child: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'more_vert',
                color: theme.colorScheme.onSurface,
                size: 6.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    // Haptic feedback
    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isPlaying ? 'Playing' : 'Paused'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _previousTrack() {
    HapticFeedback.lightImpact();
    setState(() {
      _currentPosition = Duration.zero;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Previous track'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _nextTrack() {
    HapticFeedback.lightImpact();
    setState(() {
      _currentPosition = Duration.zero;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Next track'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _toggleShuffle() {
    setState(() {
      _isShuffled = !_isShuffled;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isShuffled ? 'Shuffle on' : 'Shuffle off'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleRepeat() {
    setState(() {
      _repeatMode = (_repeatMode + 1) % 3;
    });

    String message;
    switch (_repeatMode) {
      case 1:
        message = 'Repeat all';
        break;
      case 2:
        message = 'Repeat one';
        break;
      default:
        message = 'Repeat off';
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });

    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(_isFavorite ? 'Added to favorites' : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _seekTo(Duration position) {
    setState(() {
      _currentPosition = position;
    });
  }

  void _toggleLyrics() {
    if (currentSong['hasLyrics'] as bool) {
      setState(() {
        _showLyrics = !_showLyrics;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lyrics not available for this song'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _showQueue() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Queue opened'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _shareTrack() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Sharing "${currentSong['title']}" by ${currentSong['artist']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showMoreOptions() {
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
            ListTile(
              leading: CustomIconWidget(
                iconName: 'timer',
                color: Theme.of(context).colorScheme.onSurface,
                size: 6.w,
              ),
              title: const Text('Sleep Timer'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sleep timer activated')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'equalizer',
                color: Theme.of(context).colorScheme.onSurface,
                size: 6.w,
              ),
              title: const Text('Equalizer'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Equalizer opened')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'high_quality',
                color: Theme.of(context).colorScheme.onSurface,
                size: 6.w,
              ),
              title: const Text('Audio Quality'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Audio quality settings')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'playlist_add',
                color: Theme.of(context).colorScheme.onSurface,
                size: 6.w,
              ),
              title: const Text('Add to Playlist'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add to playlist')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
