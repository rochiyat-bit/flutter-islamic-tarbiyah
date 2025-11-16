class Progress {
  final int? id;
  final int materialId;
  final String completedAt;
  final int readingTimeSeconds;

  Progress({
    this.id,
    required this.materialId,
    required this.completedAt,
    required this.readingTimeSeconds,
  });

  // Convert Progress object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'material_id': materialId,
      'completed_at': completedAt,
      'reading_time_seconds': readingTimeSeconds,
    };
  }

  // Create Progress object from Map
  factory Progress.fromMap(Map<String, dynamic> map) {
    return Progress(
      id: map['id'] as int?,
      materialId: map['material_id'] as int,
      completedAt: map['completed_at'] as String,
      readingTimeSeconds: map['reading_time_seconds'] as int,
    );
  }

  // Copy with method for creating modified copies
  Progress copyWith({
    int? id,
    int? materialId,
    String? completedAt,
    int? readingTimeSeconds,
  }) {
    return Progress(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      completedAt: completedAt ?? this.completedAt,
      readingTimeSeconds: readingTimeSeconds ?? this.readingTimeSeconds,
    );
  }
}
