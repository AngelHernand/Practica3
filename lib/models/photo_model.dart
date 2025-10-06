class PhotoModel {
  final String id;
  final String filePath;
  final DateTime createdAt;
  final String? filter;
  final String? cameraPosition;
  final Map<String, dynamic>? exifData;
  final List<String> tags;

  const PhotoModel({
    required this.id,
    required this.filePath,
    required this.createdAt,
    this.filter,
    this.cameraPosition,
    this.exifData,
    this.tags = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'filePath': filePath,
      'createdAt': createdAt.toIso8601String(),
      'filter': filter,
      'cameraPosition': cameraPosition,
      'exifData': exifData,
      'tags': tags,
    };
  }

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'],
      filePath: json['filePath'],
      createdAt: DateTime.parse(json['createdAt']),
      filter: json['filter'],
      cameraPosition: json['cameraPosition'],
      exifData: json['exifData'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  PhotoModel copyWith({
    String? id,
    String? filePath,
    DateTime? createdAt,
    String? filter,
    String? cameraPosition,
    Map<String, dynamic>? exifData,
    List<String>? tags,
  }) {
    return PhotoModel(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
      createdAt: createdAt ?? this.createdAt,
      filter: filter ?? this.filter,
      cameraPosition: cameraPosition ?? this.cameraPosition,
      exifData: exifData ?? this.exifData,
      tags: tags ?? this.tags,
    );
  }
}