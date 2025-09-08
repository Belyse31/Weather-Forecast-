import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RadarControlsWidget extends StatelessWidget {
  final bool isPlaying;
  final double currentTime;
  final double maxTime;
  final VoidCallback onPlayPause;
  final ValueChanged<double> onTimeChanged;
  final VoidCallback onSpeedToggle;
  final String speedLabel;

  const RadarControlsWidget({
    super.key,
    required this.isPlaying,
    required this.currentTime,
    required this.maxTime,
    required this.onPlayPause,
    required this.onTimeChanged,
    required this.onSpeedToggle,
    required this.speedLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Time slider
          Row(
            children: [
              Text(
                _formatTime(currentTime),
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
              Expanded(
                child: Slider(
                  value: currentTime,
                  min: 0,
                  max: maxTime,
                  divisions: maxTime.toInt(),
                  onChanged: onTimeChanged,
                  activeColor: AppTheme.lightTheme.colorScheme.primary,
                  inactiveColor: AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.3),
                ),
              ),
              Text(
                _formatTime(maxTime),
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildControlButton(
                icon: isPlaying ? 'pause' : 'play_arrow',
                onTap: onPlayPause,
                tooltip: isPlaying ? 'Pause' : 'Play',
              ),
              _buildControlButton(
                icon: 'speed',
                label: speedLabel,
                onTap: onSpeedToggle,
                tooltip: 'Animation Speed',
              ),
              _buildControlButton(
                icon: 'replay',
                onTap: () => onTimeChanged(0),
                tooltip: 'Restart',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required String icon,
    String? label,
    required VoidCallback onTap,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: icon,
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 20,
              ),
              if (label != null) ...[
                SizedBox(width: 1.w),
                Text(
                  label,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(double time) {
    final hours = time ~/ 60;
    final minutes = (time % 60).toInt();
    if (hours == 0) {
      return '${minutes}m';
    }
    return '${hours}h ${minutes}m';
  }
}
