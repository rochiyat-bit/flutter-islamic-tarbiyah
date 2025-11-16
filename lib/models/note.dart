class Note {
  final int? id;
  final int materialId;
  final String content;
  final String createdAt;
  final String updatedAt;

  Note({
    this.id,
    required this.materialId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert Note object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'material_id': materialId,
      'content': content,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // Create Note object from Map
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      materialId: map['material_id'] as int,
      content: map['content'] as String,
      createdAt: map['created_at'] as String,
      updatedAt: map['updated_at'] as String,
    );
  }

  // Copy with method for creating modified copies
  Note copyWith({
    int? id,
    int? materialId,
    String? content,
    String? createdAt,
    String? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
