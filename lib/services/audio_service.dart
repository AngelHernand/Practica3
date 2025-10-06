import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:share_plus/share_plus.dart';

class AudioService {
  static Future<String> generateRecordingPath() async {
    final appDir = await getApplicationDocumentsDirectory();
    final audioDir = Directory(path.join(appDir.path, 'recordings'));
    
    if (!await audioDir.exists()) {
      await audioDir.create(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'recording_$timestamp.aac';
    
    return path.join(audioDir.path, fileName);
  }

  static Future<void> saveRecordingMetadata(
    String filePath,
    Duration duration,
    dynamic quality, // Using dynamic since AudioQuality enum is not available here
  ) async {
    // In a real implementation, you would save metadata to a database
    // For now, we'll just create a simple metadata file
    final metadataPath = '${filePath}.metadata';
    final metadata = {
      'duration': duration.inSeconds,
      'quality': quality.toString(),
      'created': DateTime.now().toIso8601String(),
    };
    
    final file = File(metadataPath);
    await file.writeAsString(metadata.toString());
  }

  static Future<List<String>> getRecordingsPaths() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final audioDir = Directory(path.join(appDir.path, 'recordings'));
      
      if (!await audioDir.exists()) {
        return [];
      }

      final files = await audioDir
          .list()
          .where((entity) => 
              entity is File && 
              (entity.path.endsWith('.aac') || 
               entity.path.endsWith('.mp3') || 
               entity.path.endsWith('.m4a')))
          .cast<File>()
          .toList();

      // Sort by modification date (newest first)
      files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));

      return files.map((file) => file.path).toList();
    } catch (e) {
      throw Exception('Error getting recordings: $e');
    }
  }

  static Future<void> shareRecording(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await Share.shareXFiles([XFile(filePath)]);
      }
    } catch (e) {
      throw Exception('Error sharing recording: $e');
    }
  }

  static Future<void> renameRecording(String oldPath, String newName) async {
    try {
      final file = File(oldPath);
      if (await file.exists()) {
        final directory = file.parent;
        final extension = path.extension(oldPath);
        final newPath = path.join(directory.path, '$newName$extension');
        
        await file.rename(newPath);
        
        // Also rename metadata file if it exists
        final oldMetadataPath = '$oldPath.metadata';
        final newMetadataPath = '$newPath.metadata';
        final metadataFile = File(oldMetadataPath);
        if (await metadataFile.exists()) {
          await metadataFile.rename(newMetadataPath);
        }
      }
    } catch (e) {
      throw Exception('Error renaming recording: $e');
    }
  }

  static Future<void> deleteRecording(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        
        // Also delete metadata file if it exists
        final metadataPath = '$filePath.metadata';
        final metadataFile = File(metadataPath);
        if (await metadataFile.exists()) {
          await metadataFile.delete();
        }
      }
    } catch (e) {
      throw Exception('Error deleting recording: $e');
    }
  }
}