import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class FloatingPlayButtonWidget extends StatelessWidget {
  final bool isVisible;
  final bool isPlaying;
  final String? currentSong;
  final String? currentArtist;
  final VoidCallback? onTap;
  final VoidCallback? onPlayPause;

  const FloatingPlayButtonWidget({
    super.key,
    this.isVisible = false,
    this.isPlaying = false,
    this.currentSong,
    this.currentArtist,
    this.onTap,
    this.onPlayPause,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return isVisible
        ? Positioned(
            bottom: 20.h,
            right: 4.w,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: 14.w,
                height: 14.w,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: CustomIconWidget(
                    iconName: isPlaying ? 'pause' : 'play_arrow',
                    color: theme.colorScheme.onPrimary,
                    size: 24,
                  ),
                ),
              ),
            ),
          )
        : const SizedBox.shrink();
  }
}
