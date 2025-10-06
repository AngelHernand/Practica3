class AudioModel {
  final String id;
  final String filePath;
  final DateTime createdAt;
  final Duration duration;
  final String quality;
  final List<String> tags;
  final String? title;

  const AudioModel({
    required this.id,
    required this.filePath,
    required this.createdAt,
    required this.duration,
    required this.quality,
    this.tags = const [],
    this.title,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'filePath': filePath,
      'createdAt': createdAt.toIso8601String(),
      'duration': duration.inMilliseconds,
      'quality': quality,
      'tags': tags,
      'title': title,
    };
  }

  factory AudioModel.fromJson(Map<String, dynamic> json) {
    return AudioModel(
      id: json['id'],
      filePath: json['filePath'],
      createdAt: DateTime.parse(json['createdAt']),
      duration: Duration(milliseconds: json['duration']),
      quality: json['quality'],
      tags: List<String>.from(json['tags'] ?? []),
      title: json['title'],
    );
  }

  AudioModel copyWith({
    String? id,
    String? filePath,
    DateTime? createdAt,
    Duration? duration,
    String? quality,
    List<String>? tags,
    String? title,
  }) {
    return AudioModel(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
      createdAt: createdAt ?? this.createdAt,
      duration: duration ?? this.duration,
      quality: quality ?? this.quality,
      tags: tags ?? this.tags,
      title: title ?? this.title,
    );
  }
}