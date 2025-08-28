import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import './music_card_widget.dart';

class RecentlyPlayedWidget extends StatelessWidget {
  final List<Map<String, dynamic>> recentlyPlayedData;
  final Function(Map<String, dynamic>)? onMusicTap;
  final Function(Map<String, dynamic>)? onPlayTap;
  final Function(Map<String, dynamic>)? onLongPress;

  const RecentlyPlayedWidget({
    super.key,
    required this.recentlyPlayedData,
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
                'Recently Played',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to see all recently played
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
            itemCount: recentlyPlayedData.length,
            itemBuilder: (context, index) {
              final musicItem = recentlyPlayedData[index];
              return MusicCardWidget(
                musicData: musicItem,
                onTap: () => onMusicTap?.call(musicItem),
                onPlayTap: () => onPlayTap?.call(musicItem),
                onLongPress: () => onLongPress?.call(musicItem),
              );
            },
          ),
        ),
      ],
    );
  }
}
