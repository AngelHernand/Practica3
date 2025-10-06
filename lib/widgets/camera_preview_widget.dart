import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraPreviewWidget extends StatelessWidget {
  final CameraController controller;
  final bool isPreviewPaused;
  final String currentFilter;
  final Function(TapDownDetails) onTap;

  const CameraPreviewWidget({
    super.key,
    required this.controller,
    required this.isPreviewPaused,
    required this.currentFilter,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: onTap,
      child: Stack(
        children: [
          CameraPreview(controller),
          
          // Filter overlay
          if (currentFilter != 'none')
            Positioned.fill(
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  _getFilterColor(),
                  _getBlendMode(),
                ),
                child: Container(),
              ),
            ),
          
          // Pause overlay
          if (isPreviewPaused)
            Positioned.fill(
              child: Container(
                color: Colors.white.withOpacity(0.8),
              ),
            ),
        ],
      ),
    );
  }

  Color _getFilterColor() {
    switch (currentFilter) {
      case 'grayscale':
        return Colors.black.withOpacity(0.0);
      case 'sepia':
        return Colors.brown.withOpacity(0.3);
      case 'brightness':
        return Colors.yellow.withOpacity(0.2);
      case 'contrast':
        return Colors.black.withOpacity(0.1);
      default:
        return Colors.transparent;
    }
  }

  BlendMode _getBlendMode() {
    switch (currentFilter) {
      case 'sepia':
        return BlendMode.multiply;
      case 'brightness':
        return BlendMode.screen;
      case 'contrast':
        return BlendMode.overlay;
      default:
        return BlendMode.srcOver;
    }
  }
}