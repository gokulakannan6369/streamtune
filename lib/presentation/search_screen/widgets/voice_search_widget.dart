import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class VoiceSearchWidget extends StatefulWidget {
  final Function(String) onVoiceResult;
  final VoidCallback onClose;

  const VoiceSearchWidget({
    super.key,
    required this.onVoiceResult,
    required this.onClose,
  });

  @override
  State<VoiceSearchWidget> createState() => _VoiceSearchWidgetState();
}

class _VoiceSearchWidgetState extends State<VoiceSearchWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;
  bool _isListening = false;
  String _recordingPath = '';

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startListening();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.repeat(reverse: true);
  }

  Future<void> _startListening() async {
    setState(() {
      _isListening = true;
    });

    if (await _requestMicrophonePermission()) {
      await _startRecording();
    } else {
      _showPermissionDeniedMessage();
    }
  }

  Future<bool> _requestMicrophonePermission() async {
    if (kIsWeb) {
      return true; // Browser handles permissions
    }

    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<void> _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        setState(() {
          _isRecording = true;
        });

        if (kIsWeb) {
          await _audioRecorder.start(
            const RecordConfig(encoder: AudioEncoder.wav),
            path: 'voice_search_recording.wav',
          );
        } else {
          await _audioRecorder.start(
            const RecordConfig(),
            path: 'voice_search_recording.wav',
          );
        }

        // Simulate voice recognition after 3 seconds
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted && _isRecording) {
            _stopRecording();
          }
        });
      }
    } catch (e) {
      _showErrorMessage('Failed to start recording');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();

      setState(() {
        _isRecording = false;
        _isListening = false;
      });

      if (path != null) {
        // Simulate voice recognition result
        _processVoiceInput();
      }
    } catch (e) {
      _showErrorMessage('Failed to stop recording');
    }
  }

  void _processVoiceInput() {
    // Simulate voice recognition with mock results
    final List<String> mockResults = [
      'Taylor Swift',
      'Billie Eilish',
      'The Weeknd',
      'Ariana Grande',
      'Ed Sheeran',
    ];

    final randomResult =
        mockResults[DateTime.now().millisecond % mockResults.length];

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        widget.onVoiceResult(randomResult);
        widget.onClose();
      }
    });
  }

  void _showPermissionDeniedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Microphone permission is required for voice search'),
        duration: Duration(seconds: 3),
      ),
    );
    widget.onClose();
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: theme.colorScheme.surface.withValues(alpha: 0.95),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Close button
          Positioned(
            top: 8.h,
            right: 4.w,
            child: GestureDetector(
              onTap: () {
                if (_isRecording) {
                  _stopRecording();
                }
                widget.onClose();
              },
              child: Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: CustomIconWidget(
                  iconName: 'close',
                  color: theme.colorScheme.onSurface,
                  size: 24,
                ),
              ),
            ),
          ),

          const Spacer(),

          // Voice animation
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.primary.withValues(
                      alpha: _opacityAnimation.value * 0.2,
                    ),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(
                        alpha: _opacityAnimation.value,
                      ),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: CustomIconWidget(
                      iconName: 'mic',
                      color: theme.colorScheme.primary,
                      size: 48,
                    ),
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 4.h),

          // Status text
          Text(
            _isListening ? 'Listening...' : 'Processing...',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 2.h),

          Text(
            _isRecording
                ? 'Speak now to search for music'
                : 'Processing your voice...',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),

          const Spacer(),

          // Waveform visualization
          if (_isRecording) _buildWaveform(context),

          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  Widget _buildWaveform(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 8.h,
      width: 80.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(20, (index) {
          return AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              final height =
                  (20 + (index % 3) * 15 + (_animationController.value * 30))
                      .clamp(10.0, 60.0);

              return Container(
                width: 3,
                height: height,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(
                    alpha: 0.7 + (_animationController.value * 0.3),
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}