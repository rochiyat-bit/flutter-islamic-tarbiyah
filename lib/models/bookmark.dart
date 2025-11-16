class Bookmark {
  final int? id;
  final int materialId;
  final String createdAt;

  Bookmark({
    this.id,
    required this.materialId,
    required this.createdAt,
  });

  // Convert Bookmark object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'material_id': materialId,
      'created_at': createdAt,
    };
  }

  // Create Bookmark object from Map
  factory Bookmark.fromMap(Map<String, dynamic> map) {
    return Bookmark(
      id: map['id'] as int?,
      materialId: map['material_id'] as int,
      createdAt: map['created_at'] as String,
    );
  }

  // Copy with method for creating modified copies
  Bookmark copyWith({
    int? id,
    int? materialId,
    String? createdAt,
  }) {
    return Bookmark(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
