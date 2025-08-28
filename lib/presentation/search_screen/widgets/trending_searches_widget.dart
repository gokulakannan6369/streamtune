import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class TrendingSearchesWidget extends StatelessWidget {
  final Function(String) onTrendingTap;

  const TrendingSearchesWidget({
    super.key,
    required this.onTrendingTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> trendingSearches = [
      {"query": "Taylor Swift", "isHot": true},
      {"query": "Bad Bunny", "isHot": true},
      {"query": "The Weeknd", "isHot": false},
      {"query": "Billie Eilish", "isHot": true},
      {"query": "Drake", "isHot": false},
      {"query": "Ariana Grande", "isHot": true},
      {"query": "Ed Sheeran", "isHot": false},
      {"query": "Dua Lipa", "isHot": true},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Text(
            'Trending Searches',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        SizedBox(height: 1.h),
        SizedBox(
          height: 6.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            itemCount: trendingSearches.length,
            itemBuilder: (context, index) {
              final search = trendingSearches[index];
              return GestureDetector(
                onTap: () => onTrendingTap(search["query"] as String),
                child: Container(
                  margin: EdgeInsets.only(right: 2.w),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (search["isHot"] as bool)
                        Padding(
                          padding: EdgeInsets.only(right: 1.w),
                          child: CustomIconWidget(
                            iconName: 'local_fire_department',
                            color: Colors.orange,
                            size: 16,
                          ),
                        ),
                      Text(
                        search["query"] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
