
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class CameraSearchWidget extends StatefulWidget {
  final Function(String) onSongIdentified;
  final VoidCallback onClose;

  const CameraSearchWidget({
    super.key,
    required this.onSongIdentified,
    required this.onClose,
  });

  @override
  State<CameraSearchWidget> createState() => _CameraSearchWidgetState();
}

class _CameraSearchWidgetState extends State<CameraSearchWidget>
    with TickerProviderStateMixin {
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];
  bool _isCameraInitialized = false;
  bool _isListening = false;
  bool _isProcessing = false;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _scanController;
  late Animation<double> _scanAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeCamera();
  }

  void _initializeAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _scanController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scanAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scanController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);
  }

  Future<void> _initializeCamera() async {
    if (await _requestCameraPermission()) {
      try {
        _cameras = await availableCameras();

        if (_cameras.isNotEmpty) {
          final camera = kIsWeb
              ? _cameras.firstWhere(
                  (c) => c.lensDirection == CameraLensDirection.front,
                  orElse: () => _cameras.first,
                )
              : _cameras.firstWhere(
                  (c) => c.lensDirection == CameraLensDirection.back,
                  orElse: () => _cameras.first,
                );

          _cameraController = CameraController(
            camera,
            kIsWeb ? ResolutionPreset.medium : ResolutionPreset.high,
          );

          await _cameraController!.initialize();
          await _applySettings();

          if (mounted) {
            setState(() {
              _isCameraInitialized = true;
            });
            _startListening();
          }
        }
      } catch (e) {
        _showErrorMessage('Failed to initialize camera');
      }
    } else {
      _showPermissionDeniedMessage();
    }
  }

  Future<bool> _requestCameraPermission() async {
    if (kIsWeb) return true;

    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<void> _applySettings() async {
    if (_cameraController == null) return;

    try {
      await _cameraController!.setFocusMode(FocusMode.auto);

      if (!kIsWeb) {
        try {
          await _cameraController!.setFlashMode(FlashMode.auto);
        } catch (e) {
          // Flash not supported, continue without it
        }
      }
    } catch (e) {
      // Settings not supported, continue without them
    }
  }

  void _startListening() {
    setState(() {
      _isListening = true;
    });

    _scanController.repeat();

    // Simulate song identification after 4 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted && _isListening) {
        _identifySong();
      }
    });
  }

  void _identifySong() {
    setState(() {
      _isListening = false;
      _isProcessing = true;
    });

    _scanController.stop();

    // Simulate song identification with mock results
    final List<Map<String, String>> mockSongs = [
      {'title': 'Anti-Hero', 'artist': 'Taylor Swift'},
      {'title': 'Flowers', 'artist': 'Miley Cyrus'},
      {'title': 'Unholy', 'artist': 'Sam Smith ft. Kim Petras'},
      {'title': 'As It Was', 'artist': 'Harry Styles'},
      {'title': 'Bad Habit', 'artist': 'Steve Lacy'},
    ];

    final randomSong = mockSongs[DateTime.now().millisecond % mockSongs.length];

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onSongIdentified(
            '${randomSong['title']} by ${randomSong['artist']}');
        widget.onClose();
      }
    });
  }

  void _showPermissionDeniedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Camera permission is required for visual search'),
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
    _pulseController.dispose();
    _scanController.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera preview
          if (_isCameraInitialized && _cameraController != null)
            Positioned.fill(
              child: CameraPreview(_cameraController!),
            )
          else
            Container(
              color: Colors.black,
              child: Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),

          // Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.3),
            ),
          ),

          // Close button
          Positioned(
            top: 8.h,
            right: 4.w,
            child: GestureDetector(
              onTap: widget.onClose,
              child: Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: CustomIconWidget(
                  iconName: 'close',
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),

          // Center scanning area
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Scanning frame
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _pulseAnimation.value,
                      child: Container(
                        width: 60.w,
                        height: 60.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: theme.colorScheme.primary,
                            width: 3,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            // Corner indicators
                            ..._buildCornerIndicators(theme),

                            // Scanning line
                            if (_isListening)
                              AnimatedBuilder(
                                animation: _scanAnimation,
                                builder: (context, child) {
                                  return Positioned(
                                    top: (60.w - 6) * _scanAnimation.value,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      height: 2,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.transparent,
                                            theme.colorScheme.primary,
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                            // Center icon
                            Center(
                              child: CustomIconWidget(
                                iconName: 'music_note',
                                color: theme.colorScheme.primary,
                                size: 48,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 4.h),

                // Status text
                Text(
                  _isProcessing
                      ? 'Identifying song...'
                      : _isListening
                          ? 'Listening to music...'
                          : 'Point camera at audio source',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 2.h),

                Text(
                  _isProcessing
                      ? 'Please wait while we identify the song'
                      : 'Make sure the music is playing clearly',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Bottom instructions
          Positioned(
            bottom: 12.h,
            left: 4.w,
            right: 4.w,
            child: Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info_outline',
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Hold your device near the audio source for best results',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCornerIndicators(ThemeData theme) {
    return [
      // Top-left
      Positioned(
        top: -1,
        left: -1,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: theme.colorScheme.primary, width: 4),
              left: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
        ),
      ),
      // Top-right
      Positioned(
        top: -1,
        right: -1,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: theme.colorScheme.primary, width: 4),
              right: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
        ),
      ),
      // Bottom-left
      Positioned(
        bottom: -1,
        left: -1,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: theme.colorScheme.primary, width: 4),
              left: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
        ),
      ),
      // Bottom-right
      Positioned(
        bottom: -1,
        right: -1,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: theme.colorScheme.primary, width: 4),
              right: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
        ),
      ),
    ];
  }
}
