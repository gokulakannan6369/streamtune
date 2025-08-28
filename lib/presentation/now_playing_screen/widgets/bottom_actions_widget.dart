import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class BottomActionsWidget extends StatelessWidget {
  final VoidCallback? onQueue;
  final VoidCallback? onShare;
  final VoidCallback? onLyrics;
  final VoidCallback? onMore;
  final bool hasLyrics;

  const BottomActionsWidget({
    super.key,
    this.onQueue,
    this.onShare,
    this.onLyrics,
    this.onMore,
    this.hasLyrics = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildActionButton(
            context,
            iconName: 'queue_music',
            label: 'Queue',
            onTap: onQueue,
          ),
          _buildActionButton(
            context,
            iconName: 'share',
            label: 'Share',
            onTap: onShare,
          ),
          _buildActionButton(
            context,
            iconName: 'lyrics',
            label: 'Lyrics',
            onTap: onLyrics,
            isActive: hasLyrics,
          ),
          _buildActionButton(
            context,
            iconName: 'more_horiz',
            label: 'More',
            onTap: onMore,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String iconName,
    required String label,
    VoidCallback? onTap,
    bool isActive = false,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
              size: 6.w,
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isActive
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
