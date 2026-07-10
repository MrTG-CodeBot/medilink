import 'dart:async';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:permission_handler/permission_handler.dart';

class WebRTCService {
  RTCPeerConnection? _localPeerConnection;
  RTCPeerConnection? _remotePeerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;

  final RTCVideoRenderer localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;
  String connectionStatus = 'Checking permissions...';

  // Callbacks to notify UI of state updates
  void Function(String status)? onStatusChanged;
  void Function(bool isMuted)? onAudioMuteChanged;
  void Function(bool isVideoOff)? onVideoMuteChanged;
  void Function(bool isSpeakerOn)? onSpeakerChanged;

  Future<void> initializeRenderers() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();
  }

  Future<bool> requestPermissions() async {
    final cameraStatus = await Permission.camera.request();
    final microphoneStatus = await Permission.microphone.request();
    
    return cameraStatus.isGranted && microphoneStatus.isGranted;
  }

  Future<void> startLoopbackCall() async {
    try {
      _updateStatus('Connecting...');

      // 1. Get local stream
      final Map<String, dynamic> mediaConstraints = {
        'audio': true,
        'video': {
          'facingMode': 'user',
          'width': '640',
          'height': '480',
        }
      };

      _localStream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
      localRenderer.srcObject = _localStream;

      // 2. Set up peer configuration
      final Map<String, dynamic> configuration = {
        'iceServers': [
          {'url': 'stun:stun.l.google.com:19302'},
        ]
      };

      final Map<String, dynamic> loopbackConstraints = {
        'mandatory': {},
        'optional': [
          {'DtlsSrtpKeyAgreement': true},
        ]
      };

      // 3. Create peer connections
      _localPeerConnection = await createPeerConnection(configuration, loopbackConstraints);
      _remotePeerConnection = await createPeerConnection(configuration, loopbackConstraints);

      // 4. Set up ICE candidate exchanges
      _localPeerConnection!.onIceCandidate = (candidate) {
        _remotePeerConnection?.addCandidate(candidate);
      };
      _remotePeerConnection!.onIceCandidate = (candidate) {
        _localPeerConnection?.addCandidate(candidate);
      };

      // 5. Set up remote stream receiver
      _remotePeerConnection!.onTrack = (RTCTrackEvent event) {
        if (event.streams.isNotEmpty) {
          _remoteStream = event.streams[0];
          remoteRenderer.srcObject = _remoteStream;
          _updateStatus('Connected');
        }
      };

      // 6. Add local tracks to local connection
      _localStream!.getTracks().forEach((track) {
        _localPeerConnection!.addTrack(track, _localStream!);
      });

      // 7. Create SDP Offer & Answer
      final offer = await _localPeerConnection!.createOffer({
        'mandatory': {
          'OfferToReceiveAudio': true,
          'OfferToReceiveVideo': true,
        },
        'optional': [],
      });
      await _localPeerConnection!.setLocalDescription(offer);
      await _remotePeerConnection!.setRemoteDescription(offer);

      final answer = await _remotePeerConnection!.createAnswer({
        'mandatory': {
          'OfferToReceiveAudio': true,
          'OfferToReceiveVideo': true,
        },
        'optional': [],
      });
      await _remotePeerConnection!.setLocalDescription(answer);
      await _localPeerConnection!.setRemoteDescription(answer);

      // Enable speakerphone by default
      Helper.setSpeakerphoneOn(_isSpeakerOn);

    } catch (e) {
      _updateStatus('Simulator Mode (Camera unavailable)');
      // If camera fails, fail gracefully (common on VM simulators without webcam support)
      // We will assign a dummy object to satisfy renderers or just rely on state flags
    }
  }

  void toggleMic() {
    if (_localStream != null) {
      final audioTracks = _localStream!.getAudioTracks();
      if (audioTracks.isNotEmpty) {
        _isMuted = !_isMuted;
        audioTracks.first.enabled = !_isMuted;
        onAudioMuteChanged?.call(_isMuted);
      }
    }
  }

  void toggleCamera() {
    if (_localStream != null) {
      final videoTracks = _localStream!.getVideoTracks();
      if (videoTracks.isNotEmpty) {
        _isVideoOff = !_isVideoOff;
        videoTracks.first.enabled = !_isVideoOff;
        onVideoMuteChanged?.call(_isVideoOff);
      }
    }
  }

  void toggleSpeaker() {
    _isSpeakerOn = !_isSpeakerOn;
    Helper.setSpeakerphoneOn(_isSpeakerOn);
    onSpeakerChanged?.call(_isSpeakerOn);
  }

  Future<void> switchCamera() async {
    if (_localStream != null) {
      final videoTracks = _localStream!.getVideoTracks();
      if (videoTracks.isNotEmpty) {
        await Helper.switchCamera(videoTracks.first);
      }
    }
  }

  Future<void> endCall() async {
    _updateStatus('Disconnected');
    
    // Stop tracks
    try {
      _localStream?.getTracks().forEach((track) => track.stop());
    } catch (_) {}
    try {
      _remoteStream?.getTracks().forEach((track) => track.stop());
    } catch (_) {}

    // Dispose streams
    try {
      await _localStream?.dispose();
    } catch (_) {}
    try {
      await _remoteStream?.dispose();
    } catch (_) {}
    
    // Close connections
    try {
      await _localPeerConnection?.close();
    } catch (_) {}
    try {
      await _remotePeerConnection?.close();
    } catch (_) {}
    
    _localPeerConnection = null;
    _remotePeerConnection = null;
    _localStream = null;
    _remoteStream = null;

    // Dispose srcObject bindings
    try {
      localRenderer.srcObject = null;
    } catch (_) {}
    try {
      remoteRenderer.srcObject = null;
    } catch (_) {}
    
    // Dispose renderers
    try {
      localRenderer.dispose();
    } catch (_) {}
    try {
      remoteRenderer.dispose();
    } catch (_) {}
  }

  void _updateStatus(String status) {
    connectionStatus = status;
    onStatusChanged?.call(status);
  }
}
