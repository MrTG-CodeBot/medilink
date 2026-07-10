import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../appointment/providers/appointment_provider.dart';
import '../../appointment/models/appointment.dart';
import '../services/webrtc_service.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
class VideoCallScreen extends ConsumerStatefulWidget {
  final String appointmentId;

  const VideoCallScreen({
    super.key,
    required this.appointmentId,
  });

  @override
  ConsumerState<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends ConsumerState<VideoCallScreen> {
  late final WebRTCService _webrtcService;
  
  bool _isPermissionGranted = false;
  bool _isConnecting = true;
  bool _isSimulatorMode = false;
  
  // Audio/Video control states
  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;
  String _statusMessage = 'Connecting...';
  
  // Timer States
  Timer? _callTimer;
  int _secondsElapsed = 0;

  @override
  void initState() {
    super.initState();
    _webrtcService = WebRTCService();
    _initializeCall();
  }

  @override
  void dispose() {
    _callTimer?.cancel();
    _webrtcService.endCall();
    super.dispose();
  }

  Future<void> _initializeCall() async {
    // 1. Request permissions
    final hasPermissions = await _webrtcService.requestPermissions();
    if (!hasPermissions) {
      if (mounted) {
        _showPermissionDeniedDialog();
      }
      return;
    }

    setState(() {
      _isPermissionGranted = true;
    });

    // 2. Initialize renderers
    await _webrtcService.initializeRenderers();

    // 3. Register state update callbacks
    _webrtcService.onStatusChanged = (status) {
      if (mounted) {
        setState(() {
          _statusMessage = status;
          _isConnecting = status == 'Connecting...';
          _isSimulatorMode = status.contains('Simulator');
        });
      }
    };
    _webrtcService.onAudioMuteChanged = (isMuted) {
      if (mounted) setState(() => _isMuted = isMuted);
    };
    _webrtcService.onVideoMuteChanged = (isVideoOff) {
      if (mounted) setState(() => _isVideoOff = isVideoOff);
    };
    _webrtcService.onSpeakerChanged = (isSpeakerOn) {
      if (mounted) setState(() => _isSpeakerOn = isSpeakerOn);
    };

    // 4. Start call loopback stream
    await _webrtcService.startLoopbackCall();

    // 5. Start call duration timer
    _startTimer();
  }

  void _startTimer() {
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _secondsElapsed++;
        });
      }
    });
  }

  String _formatDuration(int totalSeconds) {
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.error),
            SizedBox(width: 8),
            Text('Permissions Required'),
          ],
        ),
        content: const Text(
          'CareSync needs Camera and Microphone permissions to establish secure video calls. Please enable them in your device settings.',
        ),
        actions: [
          PrimaryButton(
            text: 'Go Back',
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
          ),
        ],
      ),
    );
  }

  void _handleEndCall() {
    // 1. Increment completed call counts in state
    ref.read(appointmentProvider.notifier).incrementCompletedCalls();
    
    // 2. Mark appointment as completed/confirmed (or keep status as confirmed, but we register the completion count)
    // Optionally update status of the appointment to confirmed/completed
    if (widget.appointmentId.isNotEmpty) {
      ref.read(appointmentProvider.notifier).updateStatus(widget.appointmentId, AppointmentStatus.confirmed);
    }
    
    // 3. Pop Screen
    context.pop();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Video call ended. Statistics updated.'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_isPermissionGranted) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    // Find the current active appointment to display name
    final appointments = ref.watch(appointmentProvider);
    final appointment = appointments.firstWhere(
      (e) => e.id == widget.appointmentId,
      orElse: () => const Appointment(
        id: '',
        patientName: 'Emma Wilson',
        patientId: 'PT10231',
        age: 29,
        gender: 'Female',
        phone: '',
        time: '',
        date: '',
        status: AppointmentStatus.confirmed,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Fullscreen Remote Video View (WebRTC Loopback stream)
          Positioned.fill(
            child: _isVideoOff
                ? _buildPlaceholderAvatar(appointment.patientName, isRemote: true)
                : _isSimulatorMode
                    ? _buildSimulatorPlaceholder(appointment.patientName)
                    : RTCVideoView(
                        _webrtcService.remoteRenderer,
                        objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                      ),
          ),

          // 2. Floating Pill: Timer and Status
          Positioned(
            top: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Call status chip
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: _isConnecting ? AppColors.warning : AppColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        _statusMessage,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Live timer pill
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    'Live • ${_formatDuration(_secondsElapsed)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 3. Floating local video preview (top-right card)
          Positioned(
            top: 110.h,
            right: 20.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                width: 110.w,
                height: 160.h,
                color: Colors.grey[900],
                child: _isVideoOff
                    ? _buildPlaceholderAvatar('You', isRemote: false)
                    : _isSimulatorMode
                        ? _buildSimulatorPreviewPlaceholder()
                        : RTCVideoView(
                            _webrtcService.localRenderer,
                            mirror: true,
                            objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                          ),
              ),
            ),
          ),

          // 4. Floating control panel at bottom
          Positioned(
            bottom: 40.h,
            left: 20.w,
            right: 20.w,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Mic button
                  _buildControlCircleButton(
                    icon: _isMuted ? Icons.mic_off_rounded : Icons.mic_rounded,
                    isActive: !_isMuted,
                    onTap: () => _webrtcService.toggleMic(),
                  ),
                  
                  // Camera toggle button
                  _buildControlCircleButton(
                    icon: _isVideoOff ? Icons.videocam_off_rounded : Icons.videocam_rounded,
                    isActive: !_isVideoOff,
                    onTap: () => _webrtcService.toggleCamera(),
                  ),

                  // Speakerphone toggle button
                  _buildControlCircleButton(
                    icon: _isSpeakerOn ? Icons.volume_up_rounded : Icons.volume_down_rounded,
                    isActive: _isSpeakerOn,
                    onTap: () => _webrtcService.toggleSpeaker(),
                  ),

                  // Switch camera button (if not in simulator mode)
                  _buildControlCircleButton(
                    icon: Icons.flip_camera_ios_rounded,
                    isActive: true,
                    onTap: () => _webrtcService.switchCamera(),
                  ),

                  // End call button (red, slightly larger)
                  InkWell(
                    onTap: _handleEndCall,
                    child: Container(
                      padding: EdgeInsets.all(14.w),
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.call_end_rounded,
                        color: Colors.white,
                        size: 28.sp,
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

  Widget _buildControlCircleButton({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isActive ? Colors.white.withOpacity(0.15) : Colors.red.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : AppColors.error,
          size: 24.sp,
        ),
      ),
    );
  }

  Widget _buildPlaceholderAvatar(String name, {required bool isRemote}) {
    return Container(
      color: Colors.grey[900],
      child: Center(
        child: CircleAvatar(
          radius: isRemote ? 50.r : 25.r,
          backgroundColor: AppColors.primary.withOpacity(0.2),
          child: Text(
            name.split(' ').map((s) => s[0]).join(),
            style: TextStyle(
              fontSize: isRemote ? 32.sp : 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSimulatorPlaceholder(String patientName) {
    return Container(
      color: const Color(0xff111827),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 54.r,
              backgroundColor: AppColors.primary.withOpacity(0.15),
              child: Icon(
                Icons.person_rounded,
                size: 64.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              patientName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Telehealth Consultation Feed',
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 24.h),
            const SizedBox(
              width: 150,
              child: LinearProgressIndicator(
                color: AppColors.primary,
                backgroundColor: Color(0xff1f2937),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulatorPreviewPlaceholder() {
    return Container(
      color: const Color(0xff1f2937),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.videocam_rounded,
              color: Colors.white.withOpacity(0.4),
              size: 24.sp,
            ),
            SizedBox(height: 6.h),
            Text(
              'Your Video',
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
