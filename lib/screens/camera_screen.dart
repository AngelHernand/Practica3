import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:vibration/vibration.dart';
import 'dart:async';
import '../main.dart';
import '../services/camera_service.dart';
import '../widgets/camera_controls.dart';
import '../widgets/camera_preview_widget.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isPreviewPaused = false;
  
  // Camera settings
  FlashMode _currentFlashMode = FlashMode.auto;
  int _selectedCameraIndex = 0;
  double _zoomLevel = 1.0;
  double _minZoom = 1.0;
  double _maxZoom = 1.0;
  
  // Timer
  Timer? _timer;
  int _timerSeconds = 0;
  bool _isTimerActive = false;
  
  // Filter
  String _currentFilter = 'none';
  
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _initializeCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cameraController?.dispose();
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    if (cameras.isEmpty) {
      return;
    }

    await _requestPermissions();
    
    _cameraController = CameraController(
      cameras[_selectedCameraIndex],
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await _cameraController!.initialize();
      await _cameraController!.setFlashMode(_currentFlashMode);
      
      _minZoom = await _cameraController!.getMinZoomLevel();
      _maxZoom = await _cameraController!.getMaxZoomLevel();
      
      if (mounted) {
        setState(() {
          _isCameraInitialized = true;
        });
        _animationController.forward();
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
    }
  }

  Future<void> _requestPermissions() async {
    await [
      Permission.camera,
      Permission.storage,
      Permission.photos,
    ].request();
  }

  Future<void> _takePicture() async {
    if (!_isCameraInitialized || _cameraController == null) return;

    try {
      // Haptic feedback
      // if (await Vibration.hasVibrator() ?? false) {
      //   Vibration.vibrate(duration: 100);
      // }

      final image = await _cameraController!.takePicture();
      
      // Save image with metadata
      await CameraService.saveImageWithMetadata(
        image,
        _currentFilter,
        _selectedCameraIndex == 0 ? 'back' : 'front',
      );

      // Show capture animation
      setState(() {
        _isPreviewPaused = true;
      });
      
      await Future.delayed(const Duration(milliseconds: 200));
      
      setState(() {
        _isPreviewPaused = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Foto guardada exitosamente'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint('Error taking picture: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al tomar la foto: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _switchCamera() async {
    if (cameras.length < 2) return;

    _selectedCameraIndex = (_selectedCameraIndex + 1) % cameras.length;
    
    await _cameraController?.dispose();
    await _initializeCamera();
  }

  Future<void> _setFlashMode(FlashMode mode) async {
    if (_cameraController == null) return;
    
    try {
      await _cameraController!.setFlashMode(mode);
      setState(() {
        _currentFlashMode = mode;
      });
    } catch (e) {
      debugPrint('Error setting flash mode: $e');
    }
  }

  void _startTimer(int seconds) {
    setState(() {
      _timerSeconds = seconds;
      _isTimerActive = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timerSeconds--;
      });

      if (_timerSeconds <= 0) {
        timer.cancel();
        setState(() {
          _isTimerActive = false;
        });
        _takePicture();
      }
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    setState(() {
      _isTimerActive = false;
      _timerSeconds = 0;
    });
  }

  void _setZoom(double zoom) {
    if (_cameraController == null) return;
    
    final clampedZoom = zoom.clamp(_minZoom, _maxZoom);
    _cameraController!.setZoomLevel(clampedZoom);
    setState(() {
      _zoomLevel = clampedZoom;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _isCameraInitialized
          ? Stack(
              children: [
                // Camera preview
                Positioned.fill(
                  child: FadeTransition(
                    opacity: _animation,
                    child: CameraPreviewWidget(
                      controller: _cameraController!,
                      isPreviewPaused: _isPreviewPaused,
                      currentFilter: _currentFilter,
                      onTap: (details) {
                        // Auto focus
                        final box = context.findRenderObject() as RenderBox;
                        final offset = box.globalToLocal(details.globalPosition);
                        final point = Offset(
                          offset.dx / box.size.width,
                          offset.dy / box.size.height,
                        );
                        _cameraController?.setFocusPoint(point);
                        _cameraController?.setExposurePoint(point);
                      },
                    ),
                  ),
                ),
                
                // Timer overlay
                if (_isTimerActive)
                  Center(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$_timerSeconds',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Controls
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CameraControls(
                    flashMode: _currentFlashMode,
                    onFlashModeChanged: _setFlashMode,
                    onCameraSwitched: _switchCamera,
                    onPictureTaken: _takePicture,
                    onTimerStarted: _startTimer,
                    onTimerCancelled: _cancelTimer,
                    isTimerActive: _isTimerActive,
                    currentFilter: _currentFilter,
                    onFilterChanged: (filter) {
                      setState(() {
                        _currentFilter = filter;
                      });
                    },
                    zoomLevel: _zoomLevel,
                    minZoom: _minZoom,
                    maxZoom: _maxZoom,
                    onZoomChanged: _setZoom,
                  ),
                ),
              ],
            )
          : const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ),
    );
  }
}