import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class SocialSectionWidget extends StatelessWidget {
  final bool friendActivityVisible;
  final bool sharingEnabled;
  final bool socialMediaIntegration;
  final Function(bool) onFriendActivityChanged;
  final Function(bool) onSharingChanged;
  final Function(bool) onSocialMediaChanged;

  const SocialSectionWidget({
    super.key,
    required this.friendActivityVisible,
    required this.sharingEnabled,
    required this.socialMediaIntegration,
    required this.onFriendActivityChanged,
    required this.onSharingChanged,
    required this.onSocialMediaChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
            'Social',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),

          // Friend Activity Visibility
          _buildToggleOption(
            context,
            'Friend Activity',
            'Let friends see what you\'re listening to',
            friendActivityVisible,
            onFriendActivityChanged,
            theme,
            'people',
          ),

          SizedBox(height: 2.h),

          // Sharing Preferences
          _buildToggleOption(
            context,
            'Music Sharing',
            'Allow sharing songs and playlists',
            sharingEnabled,
            onSharingChanged,
            theme,
            'share',
          ),

          SizedBox(height: 2.h),

          // Social Media Integration
          _buildToggleOption(
            context,
            'Social Media Integration',
            'Connect with Facebook, Twitter, and Instagram',
            socialMediaIntegration,
            onSocialMediaChanged,
            theme,
            'link',
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption(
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
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: CustomIconWidget(
            iconName: iconName,
            color: theme.colorScheme.primary,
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
