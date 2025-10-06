import 'package:flutter/material.dart';
// import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:vibration/vibration.dart';
import 'dart:async';
import 'dart:io';

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> with TickerProviderStateMixin {
  // final Record _audioRecorder = Record();
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Recording state
  bool _isRecording = false;
  Duration _recordingDuration = Duration.zero;
  Timer? _recordingTimer;
  String? _currentRecordingPath;
  
  // Playback state
  bool _isPlaying = false;
  Duration _playbackDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;
  String? _currentPlayingPath;
  
  // Animation controllers
  late AnimationController _recordAnimationController;
  late Animation<double> _recordAnimation;
  
  // Audio level simulation
  double _audioLevel = 0.0;
  Timer? _levelTimer;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _requestPermissions();
    _initializeAudioPlayer();
  }

  @override
  void dispose() {
    _recordingTimer?.cancel();
    _levelTimer?.cancel();
    _audioPlayer.dispose();
    _recordAnimationController.dispose();
    super.dispose();
  }

  void _initializeControllers() {
    _recordAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _recordAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _recordAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  Future<void> _requestPermissions() async {
    await [
      Permission.microphone,
      Permission.storage,
    ].request();
  }

  void _initializeAudioPlayer() {
    _audioPlayer.onDurationChanged.listen((duration) {
      setState(() {
        _totalDuration = duration;
      });
    });

    _audioPlayer.onPositionChanged.listen((position) {
      setState(() {
        _playbackDuration = position;
      });
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _isPlaying = false;
        _playbackDuration = Duration.zero;
      });
    });
  }

  Future<String> _generateRecordingPath() async {
    final directory = Directory('/storage/emulated/0/Music/MyRecordings');
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${directory.path}/recording_$timestamp.m4a';
  }

  Future<void> _startRecording() async {
    try {
      final hasPermission = await Permission.microphone.isGranted;
      if (!hasPermission) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Se requiere permiso de micrófono'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Simulamos grabación
      final path = await _generateRecordingPath();

      // if (await Vibration.hasVibrator() ?? false) {
      //   Vibration.vibrate(duration: 100);
      // }

      setState(() {
        _isRecording = true;
        _currentRecordingPath = path;
        _recordingDuration = Duration.zero;
      });

      _recordAnimationController.repeat(reverse: true);
      _startRecordingTimer();
      _startAudioLevelMonitoring();

    } catch (e) {
      debugPrint('Error starting recording: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al iniciar grabación: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _stopRecording() async {
    try {
      // Simulamos parar la grabación
      final path = _currentRecordingPath;
      
      // if (await Vibration.hasVibrator() ?? false) {
      //   Vibration.vibrate(duration: 100);
      // }

      setState(() {
        _isRecording = false;
        _audioLevel = 0.0;
      });

      _recordAnimationController.stop();
      _recordingTimer?.cancel();
      _levelTimer?.cancel();

      if (path != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Grabación simulada guardada exitosamente'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint('Error stopping recording: $e');
    }
  }

  void _startRecordingTimer() {
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordingDuration = Duration(seconds: _recordingDuration.inSeconds + 1);
      });
    });
  }

  void _startAudioLevelMonitoring() {
    _levelTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!_isRecording) {
        timer.cancel();
        return;
      }
      
      setState(() {
        _audioLevel = (0.2 + (0.8 * (DateTime.now().millisecondsSinceEpoch % 1000) / 1000));
      });
    });
  }

  Future<void> _playAudio(String path) async {
    try {
      if (_isPlaying) {
        await _audioPlayer.stop();
        setState(() {
          _isPlaying = false;
          _playbackDuration = Duration.zero;
        });
        return;
      }

      await _audioPlayer.play(DeviceFileSource(path));
      setState(() {
        _isPlaying = true;
        _currentPlayingPath = path;
      });
    } catch (e) {
      debugPrint('Error playing audio: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al reproducir audio: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildRecordingControls() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Audio level indicator
        Container(
          height: 100,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: CustomPaint(
            painter: WaveformPainter(_audioLevel),
            size: const Size(double.infinity, 100),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Recording duration
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            _formatDuration(_recordingDuration),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'monospace',
            ),
          ),
        ),
        
        const SizedBox(height: 30),
        
        // Recording button
        GestureDetector(
          onTap: _isRecording ? _stopRecording : _startRecording,
          child: AnimatedBuilder(
            animation: _recordAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _isRecording ? _recordAnimation.value : 1.0,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _isRecording ? Colors.red : Colors.red.withOpacity(0.8),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: _isRecording ? 5 : 0,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isRecording ? Icons.stop : Icons.mic,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecordingsList() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Grabaciones Recientes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Placeholder for recordings list
            const Center(
              child: Text('No hay grabaciones disponibles'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grabadora de Audio'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).primaryColor.withOpacity(0.1),
              Colors.transparent,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildRecordingControls(),
              const SizedBox(height: 20),
              _buildRecordingsList(),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for waveform visualization
class WaveformPainter extends CustomPainter {
  final double audioLevel;
  
  WaveformPainter(this.audioLevel);
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 2;
    
    final centerY = size.height / 2;
    final barWidth = size.width / 50;
    
    for (int i = 0; i < 50; i++) {
      final x = i * barWidth;
      final height = (audioLevel * size.height / 2) * (0.5 + 0.5 * (i % 3) / 2);
      
      canvas.drawLine(
        Offset(x, centerY - height),
        Offset(x, centerY + height),
        paint,
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}