import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class PlaybackControlsWidget extends StatefulWidget {
  final bool isPlaying;
  final bool isShuffled;
  final int repeatMode; // 0: off, 1: all, 2: one
  final VoidCallback? onPrevious;
  final VoidCallback? onPlayPause;
  final VoidCallback? onNext;
  final VoidCallback? onShuffle;
  final VoidCallback? onRepeat;

  const PlaybackControlsWidget({
    super.key,
    this.isPlaying = false,
    this.isShuffled = false,
    this.repeatMode = 0,
    this.onPrevious,
    this.onPlayPause,
    this.onNext,
    this.onShuffle,
    this.onRepeat,
  });

  @override
  State<PlaybackControlsWidget> createState() => _PlaybackControlsWidgetState();
}

class _PlaybackControlsWidgetState extends State<PlaybackControlsWidget>
    with TickerProviderStateMixin {
  late AnimationController _playButtonController;
  late Animation<double> _playButtonAnimation;

  @override
  void initState() {
    super.initState();
    _playButtonController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _playButtonAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _playButtonController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _playButtonController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(PlaybackControlsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      if (widget.isPlaying) {
        _playButtonController.forward();
      } else {
        _playButtonController.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      child: Column(
        children: [
          // Secondary controls (shuffle and repeat)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSecondaryButton(
                context,
                iconName: 'shuffle',
                isActive: widget.isShuffled,
                onTap: widget.onShuffle,
              ),
              _buildRepeatButton(context),
            ],
          ),

          SizedBox(height: 3.h),

          // Main playback controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildControlButton(
                context,
                iconName: 'skip_previous',
                size: 8.w,
                onTap: widget.onPrevious,
              ),

              // Play/Pause button with animation
              AnimatedBuilder(
                animation: _playButtonAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _playButtonAnimation.value,
                    child: GestureDetector(
                      onTap: () {
                        widget.onPlayPause?.call();
                        if (widget.isPlaying) {
                          _playButtonController.reverse();
                        } else {
                          _playButtonController.forward();
                        }
                      },
                      child: Container(
                        width: 16.w,
                        height: 16.w,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomIconWidget(
                          iconName: widget.isPlaying ? 'pause' : 'play_arrow',
                          color: theme.colorScheme.onPrimary,
                          size: 8.w,
                        ),
                      ),
                    ),
                  );
                },
              ),

              _buildControlButton(
                context,
                iconName: 'skip_next',
                size: 8.w,
                onTap: widget.onNext,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(
    BuildContext context, {
    required String iconName,
    required double size,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 12.w,
        height: 12.w,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: CustomIconWidget(
          iconName: iconName,
          color: theme.colorScheme.onSurface,
          size: size,
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(
    BuildContext context, {
    required String iconName,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomIconWidget(
          iconName: iconName,
          color: isActive
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface.withValues(alpha: 0.6),
          size: 6.w,
        ),
      ),
    );
  }

  Widget _buildRepeatButton(BuildContext context) {
    final theme = Theme.of(context);
    String iconName;
    bool isActive = widget.repeatMode > 0;

    switch (widget.repeatMode) {
      case 1:
        iconName = 'repeat';
        break;
      case 2:
        iconName = 'repeat_one';
        break;
      default:
        iconName = 'repeat';
        break;
    }

    return GestureDetector(
      onTap: widget.onRepeat,
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomIconWidget(
          iconName: iconName,
          color: isActive
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface.withValues(alpha: 0.6),
          size: 6.w,
        ),
      ),
    );
  }
}
