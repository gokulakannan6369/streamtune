import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AudioQualitySectionWidget extends StatelessWidget {
  final String streamingQuality;
  final String downloadQuality;
  final bool isPremium;
  final Function(String) onStreamingQualityChanged;
  final Function(String) onDownloadQualityChanged;

  const AudioQualitySectionWidget({
    super.key,
    required this.streamingQuality,
    required this.downloadQuality,
    required this.isPremium,
    required this.onStreamingQualityChanged,
    required this.onDownloadQualityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> qualityOptions = [
      {
        'value': 'Low',
        'label': 'Low (96 kbps)',
        'description': 'Uses less data',
        'isPremium': false,
      },
      {
        'value': 'Normal',
        'label': 'Normal (160 kbps)',
        'description': 'Good quality',
        'isPremium': false,
      },
      {
        'value': 'High',
        'label': 'High (320 kbps)',
        'description': 'Best quality',
        'isPremium': true,
      },
      {
        'value': 'Lossless',
        'label': 'Lossless (FLAC)',
        'description': 'Studio quality',
        'isPremium': true,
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
            'Audio Quality',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),

          // Streaming Quality
          _buildQualitySection(
            context,
            'Streaming Quality',
            streamingQuality,
            qualityOptions,
            onStreamingQualityChanged,
            theme,
          ),

          SizedBox(height: 3.h),

          // Download Quality
          _buildQualitySection(
            context,
            'Download Quality',
            downloadQuality,
            qualityOptions,
            onDownloadQualityChanged,
            theme,
          ),
        ],
      ),
    );
  }

  Widget _buildQualitySection(
    BuildContext context,
    String title,
    String currentValue,
    List<Map<String, dynamic>> options,
    Function(String) onChanged,
    ThemeData theme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        ...options.map((option) {
          final bool isSelected = currentValue == option['value'];
          final bool isLocked = (option['isPremium'] as bool) && !isPremium;

          return GestureDetector(
            onTap: isLocked ? null : () => onChanged(option['value'] as String),
            child: Container(
              margin: EdgeInsets.only(bottom: 1.h),
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected
                      ? theme.colorScheme.primary.withValues(alpha: 0.3)
                      : theme.colorScheme.outline.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: isSelected
                        ? 'radio_button_checked'
                        : 'radio_button_unchecked',
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              option['label'] as String,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: isLocked
                                    ? theme.colorScheme.onSurface
                                        .withValues(alpha: 0.4)
                                    : theme.colorScheme.onSurface,
                              ),
                            ),
                            if (isLocked) ...[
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
                          option['description'] as String,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isLocked
                                ? theme.colorScheme.onSurface
                                    .withValues(alpha: 0.3)
                                : theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isLocked)
                    CustomIconWidget(
                      iconName: 'lock',
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                      size: 4.w,
                    ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
