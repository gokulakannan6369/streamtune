import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class DownloadsSectionWidget extends StatelessWidget {
  final String storageUsed;
  final String totalStorage;
  final double storagePercentage;
  final bool wifiOnlyDownloads;
  final bool isPremium;
  final Function(bool) onWifiOnlyChanged;
  final VoidCallback? onCleanupStorage;

  const DownloadsSectionWidget({
    super.key,
    required this.storageUsed,
    required this.totalStorage,
    required this.storagePercentage,
    required this.wifiOnlyDownloads,
    required this.isPremium,
    required this.onWifiOnlyChanged,
    this.onCleanupStorage,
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
            'Downloads',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),

          // Storage Usage
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Storage Used',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    '$storageUsed / $totalStorage',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              // Storage Progress Bar
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: storagePercentage / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      color: storagePercentage > 80
                          ? Colors.orange
                          : theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                '${storagePercentage.toStringAsFixed(1)}% used',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Cleanup Storage Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onCleanupStorage,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.3),
                  width: 1,
                ),
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'cleaning_services',
                    color: theme.colorScheme.onSurface,
                    size: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Clean Up Storage',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 3.h),

          // Wi-Fi Only Downloads (Premium Feature)
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Wi-Fi Only Downloads',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: isPremium
                                ? theme.colorScheme.onSurface
                                : theme.colorScheme.onSurface
                                    .withValues(alpha: 0.4),
                          ),
                        ),
                        if (!isPremium) ...[
                          SizedBox(width: 2.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'PREMIUM',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 10.sp,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'Save mobile data by downloading only on Wi-Fi',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isPremium
                            ? theme.colorScheme.onSurface.withValues(alpha: 0.6)
                            : theme.colorScheme.onSurface
                                .withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isPremium ? wifiOnlyDownloads : false,
                onChanged: isPremium ? onWifiOnlyChanged : null,
                activeColor: theme.colorScheme.primary,
                activeTrackColor:
                    theme.colorScheme.primary.withValues(alpha: 0.3),
                inactiveThumbColor:
                    theme.colorScheme.onSurface.withValues(alpha: 0.3),
                inactiveTrackColor:
                    theme.colorScheme.onSurface.withValues(alpha: 0.1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
