import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraControls extends StatelessWidget {
  final FlashMode flashMode;
  final Function(FlashMode) onFlashModeChanged;
  final VoidCallback onCameraSwitched;
  final VoidCallback onPictureTaken;
  final Function(int) onTimerStarted;
  final VoidCallback onTimerCancelled;
  final bool isTimerActive;
  final String currentFilter;
  final Function(String) onFilterChanged;
  final double zoomLevel;
  final double minZoom;
  final double maxZoom;
  final Function(double) onZoomChanged;

  const CameraControls({
    super.key,
    required this.flashMode,
    required this.onFlashModeChanged,
    required this.onCameraSwitched,
    required this.onPictureTaken,
    required this.onTimerStarted,
    required this.onTimerCancelled,
    required this.isTimerActive,
    required this.currentFilter,
    required this.onFilterChanged,
    required this.zoomLevel,
    required this.minZoom,
    required this.maxZoom,
    required this.onZoomChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withOpacity(0.8),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        children: [
          // Zoom slider
          if (maxZoom > minZoom)
            Slider(
              value: zoomLevel,
              min: minZoom,
              max: maxZoom,
              onChanged: onZoomChanged,
              activeColor: Colors.white,
              inactiveColor: Colors.white.withOpacity(0.3),
            ),
          
          const SizedBox(height: 8),
          
          // Top controls row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Flash control
              _buildControlButton(
                icon: _getFlashIcon(),
                onPressed: () => _showFlashModeDialog(context),
                context: context,
              ),
              
              // Timer control
              _buildControlButton(
                icon: Icons.timer,
                onPressed: isTimerActive ? onTimerCancelled : () => _showTimerDialog(context),
                context: context,
                isActive: isTimerActive,
              ),
              
              // Filter control
              _buildControlButton(
                icon: Icons.filter,
                onPressed: () => _showFilterDialog(context),
                context: context,
                isActive: currentFilter != 'none',
              ),
              
              // Switch camera
              _buildControlButton(
                icon: Icons.flip_camera_android,
                onPressed: onCameraSwitched,
                context: context,
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Capture button
          Center(
            child: GestureDetector(
              onTap: isTimerActive ? null : onPictureTaken,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 4,
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isTimerActive ? Colors.red : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required BuildContext context,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive 
              ? Colors.white.withOpacity(0.3)
              : Colors.black.withOpacity(0.3),
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }

  IconData _getFlashIcon() {
    switch (flashMode) {
      case FlashMode.auto:
        return Icons.flash_auto;
      case FlashMode.always:
        return Icons.flash_on;
      case FlashMode.off:
        return Icons.flash_off;
      default:
        return Icons.flash_auto;
    }
  }

  void _showFlashModeDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black.withOpacity(0.8),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Flash Mode',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFlashOption(context, FlashMode.auto, Icons.flash_auto, 'Auto'),
                _buildFlashOption(context, FlashMode.always, Icons.flash_on, 'On'),
                _buildFlashOption(context, FlashMode.off, Icons.flash_off, 'Off'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlashOption(BuildContext context, FlashMode mode, IconData icon, String label) {
    final isSelected = flashMode == mode;
    return GestureDetector(
      onTap: () {
        onFlashModeChanged(mode);
        Navigator.pop(context);
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _showTimerDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black.withOpacity(0.8),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Timer',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTimerOption(context, 3),
                _buildTimerOption(context, 5),
                _buildTimerOption(context, 10),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerOption(BuildContext context, int seconds) {
    return GestureDetector(
      onTap: () {
        onTimerStarted(seconds);
        Navigator.pop(context);
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            '${seconds}s',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black.withOpacity(0.8),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Filters',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildFilterOption(context, 'none', 'Normal'),
                _buildFilterOption(context, 'grayscale', 'B&W'),
                _buildFilterOption(context, 'sepia', 'Sepia'),
                _buildFilterOption(context, 'brightness', 'Bright'),
                _buildFilterOption(context, 'contrast', 'Contrast'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterOption(BuildContext context, String filterType, String label) {
    final isSelected = currentFilter == filterType;
    return GestureDetector(
      onTap: () {
        onFilterChanged(filterType);
        Navigator.pop(context);
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}