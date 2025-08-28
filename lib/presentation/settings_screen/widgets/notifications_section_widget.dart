import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class NotificationsSectionWidget extends StatelessWidget {
  final bool newReleases;
  final bool friendActivity;
  final bool recommendations;
  final bool concertAlerts;
  final Function(bool) onNewReleasesChanged;
  final Function(bool) onFriendActivityChanged;
  final Function(bool) onRecommendationsChanged;
  final Function(bool) onConcertAlertsChanged;

  const NotificationsSectionWidget({
    super.key,
    required this.newReleases,
    required this.friendActivity,
    required this.recommendations,
    required this.concertAlerts,
    required this.onNewReleasesChanged,
    required this.onFriendActivityChanged,
    required this.onRecommendationsChanged,
    required this.onConcertAlertsChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> notificationOptions = [
      {
        'title': 'New Releases',
        'description': 'Get notified when artists you follow release new music',
        'value': newReleases,
        'onChanged': onNewReleasesChanged,
        'icon': 'new_releases',
      },
      {
        'title': 'Friend Activity',
        'description': 'See when friends like songs or create playlists',
        'value': friendActivity,
        'onChanged': onFriendActivityChanged,
        'icon': 'people',
      },
      {
        'title': 'Recommendations',
        'description': 'Discover new music based on your taste',
        'value': recommendations,
        'onChanged': onRecommendationsChanged,
        'icon': 'recommend',
      },
      {
        'title': 'Concert Alerts',
        'description': 'Get notified about concerts near you',
        'value': concertAlerts,
        'onChanged': onConcertAlertsChanged,
        'icon': 'event',
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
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
          Text(
            'Notifications',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),
          ...notificationOptions.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;

            return Column(
              children: [
                _buildNotificationOption(
                  context,
                  option['title'] as String,
                  option['description'] as String,
                  option['value'] as bool,
                  option['onChanged'] as Function(bool),
                  theme,
                  option['icon'] as String,
                ),
                if (index < notificationOptions.length - 1)
                  SizedBox(height: 2.h),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildNotificationOption(
    BuildContext context,
    String title,
    String description,
    bool value,
    Function(bool) onChanged,
    ThemeData theme,
    String iconName,
  ) {
    return Row(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: value
                ? theme.colorScheme.primary.withValues(alpha: 0.1)
                : theme.colorScheme.onSurface.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(6),
          ),
          child: CustomIconWidget(
            iconName: iconName,
            color: value
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.4),
            size: 5.w,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: theme.colorScheme.primary,
          activeTrackColor: theme.colorScheme.primary.withValues(alpha: 0.3),
          inactiveThumbColor:
              theme.colorScheme.onSurface.withValues(alpha: 0.3),
          inactiveTrackColor:
              theme.colorScheme.onSurface.withValues(alpha: 0.1),
        ),
      ],
    );
  }
}
