import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';


class PlaybackSectionWidget extends StatelessWidget {
  final double crossfadeDuration;
  final bool gaplessPlayback;
  final bool volumeNormalization;
  final Function(double) onCrossfadeChanged;
  final Function(bool) onGaplessChanged;
  final Function(bool) onVolumeNormalizationChanged;

  const PlaybackSectionWidget({
    super.key,
    required this.crossfadeDuration,
    required this.gaplessPlayback,
    required this.volumeNormalization,
    required this.onCrossfadeChanged,
    required this.onGaplessChanged,
    required this.onVolumeNormalizationChanged,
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
            'Playback',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),

          // Crossfade Duration
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Crossfade',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    '${crossfadeDuration.toInt()}s',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: theme.colorScheme.primary,
                  thumbColor: theme.colorScheme.primary,
                  overlayColor:
                      theme.colorScheme.primary.withValues(alpha: 0.2),
                  inactiveTrackColor:
                      theme.colorScheme.onSurface.withValues(alpha: 0.2),
                  trackHeight: 4.0,
                  thumbShape:
                      const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                ),
                child: Slider(
                  value: crossfadeDuration,
                  min: 0,
                  max: 12,
                  divisions: 12,
                  onChanged: onCrossfadeChanged,
                ),
              ),
              Text(
                'Smooth transition between songs',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Gapless Playback
          _buildToggleOption(
            context,
            'Gapless Playback',
            'No silence between tracks',
            gaplessPlayback,
            onGaplessChanged,
            theme,
          ),

          SizedBox(height: 2.h),

          // Volume Normalization
          _buildToggleOption(
            context,
            'Volume Normalization',
            'Consistent volume across all tracks',
            volumeNormalization,
            onVolumeNormalizationChanged,
            theme,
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
  ) {
    return Row(
      children: [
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
