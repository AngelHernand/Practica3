class AppConfig {
  // App information
  static const String appName = 'Cámara y Audio App';
  static const String appVersion = '1.0.0';
  
  // Camera settings
  static const int defaultTimerSeconds = 3;
  static const List<int> timerOptions = [3, 5, 10];
  static const double defaultZoom = 1.0;
  static const double maxZoom = 8.0;
  static const String defaultImageFormat = 'jpg';
  
  // Audio settings
  static const int defaultAudioBitRate = 128000;
  static const int defaultSampleRate = 44100;
  static const String defaultAudioFormat = 'aac';
  static const List<double> playbackSpeedOptions = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];
  
  // File paths
  static const String photosDirectory = 'photos';
  static const String recordingsDirectory = 'recordings';
  static const String cacheDirectory = 'cache';
  
  // Theme colors
  static const int guindaColorValue = 0xFF722F37;
  static const int azulColorValue = 0xFF1976D2;
  
  // Grid settings
  static const int photoGridCrossAxisCount = 2;
  static const double photoGridSpacing = 8.0;
  
  // Animation durations
  static const int fadeAnimationDuration = 300;
  static const int slideAnimationDuration = 500;
  static const int recordingAnimationDuration = 1000;
  
  // Audio visualization
  static const int waveformSampleRate = 44100;
  static const double waveformSpacing = 6.0;
  
  // Limits and constraints
  static const int maxPhotoFileSize = 50 * 1024 * 1024; // 50MB
  static const int maxAudioFileSize = 100 * 1024 * 1024; // 100MB
  static const int maxRecordingDuration = 3600; // 1 hour in seconds
  
  // Feature flags
  static const bool enableHapticFeedback = true;
  static const bool enableLocationData = false;
  static const bool enableCloudSync = false;
}