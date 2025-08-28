import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import './music_card_widget.dart';

class MadeForYouWidget extends StatelessWidget {
  final List<Map<String, dynamic>> madeForYouData;
  final Function(Map<String, dynamic>)? onMusicTap;
  final Function(Map<String, dynamic>)? onPlayTap;
  final Function(Map<String, dynamic>)? onLongPress;

  const MadeForYouWidget({
    super.key,
    required this.madeForYouData,
    this.onMusicTap,
    this.onPlayTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Made for You',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to see all made for you playlists
                },
                child: Text(
                  'See all',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 30.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            itemCount: madeForYouData.length,
            itemBuilder: (context, index) {
              final playlistItem = madeForYouData[index];
              return MusicCardWidget(
                musicData: playlistItem,
                onTap: () => onMusicTap?.call(playlistItem),
                onPlayTap: () => onPlayTap?.call(playlistItem),
                onLongPress: () => onLongPress?.call(playlistItem),
              );
            },
          ),
        ),
      ],
    );
  }
}
