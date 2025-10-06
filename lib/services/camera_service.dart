import 'dart:io';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:image/image.dart' as img;

class CameraService {
  static Future<String> saveImageWithMetadata(
    XFile imageFile,
    String filter,
    String cameraPosition,
  ) async {
    try {
      // Get app directory
      final appDir = await getApplicationDocumentsDirectory();
      final photosDir = Directory(path.join(appDir.path, 'photos'));
      
      if (!await photosDir.exists()) {
        await photosDir.create(recursive: true);
      }

      // Generate filename with timestamp
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'photo_${timestamp}.jpg';
      final filePath = path.join(photosDir.path, fileName);

      // Read image data
      final bytes = await imageFile.readAsBytes();
      
      // Apply filter if needed
      Uint8List processedBytes;
      if (filter != 'none') {
        processedBytes = await _applyFilter(bytes, filter);
      } else {
        processedBytes = bytes;
      }

      // Save image
      final file = File(filePath);
      await file.writeAsBytes(processedBytes);

      return filePath;
    } catch (e) {
      throw Exception('Error saving image: $e');
    }
  }

  static Future<Uint8List> _applyFilter(Uint8List bytes, String filterType) async {
    final image = img.decodeImage(bytes);
    if (image == null) return bytes;

    img.Image processedImage;

    switch (filterType) {
      case 'grayscale':
        processedImage = img.grayscale(image);
        break;
      case 'sepia':
        processedImage = img.sepia(image);
        break;
      case 'brightness':
        processedImage = img.adjustColor(image, brightness: 1.2);
        break;
      case 'contrast':
        processedImage = img.adjustColor(image, contrast: 1.2);
        break;
      default:
        processedImage = image;
    }

    return Uint8List.fromList(img.encodeJpg(processedImage));
  }

  static Future<List<String>> getPhotosPaths() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final photosDir = Directory(path.join(appDir.path, 'photos'));
      
      if (!await photosDir.exists()) {
        return [];
      }

      final files = await photosDir
          .list()
          .where((entity) => entity is File && entity.path.endsWith('.jpg'))
          .cast<File>()
          .toList();

      // Sort by modification date (newest first)
      files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));

      return files.map((file) => file.path).toList();
    } catch (e) {
      throw Exception('Error getting photos: $e');
    }
  }

  static Future<void> deletePhoto(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw Exception('Error deleting photo: $e');
    }
  }
}