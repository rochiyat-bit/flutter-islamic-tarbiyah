class Material {
  final int? id;
  final int categoryId;
  final String title;
  final String content;
  final String level;
  final int durationMinutes;
  final int orderIndex;
  final int isCompleted;
  final String createdAt;

  Material({
    this.id,
    required this.categoryId,
    required this.title,
    required this.content,
    required this.level,
    required this.durationMinutes,
    required this.orderIndex,
    this.isCompleted = 0,
    required this.createdAt,
  });

  // Convert Material object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'title': title,
      'content': content,
      'level': level,
      'duration_minutes': durationMinutes,
      'order_index': orderIndex,
      'is_completed': isCompleted,
      'created_at': createdAt,
    };
  }

  // Create Material object from Map
  factory Material.fromMap(Map<String, dynamic> map) {
    return Material(
      id: map['id'] as int?,
      categoryId: map['category_id'] as int,
      title: map['title'] as String,
      content: map['content'] as String,
      level: map['level'] as String,
      durationMinutes: map['duration_minutes'] as int,
      orderIndex: map['order_index'] as int,
      isCompleted: map['is_completed'] as int,
      createdAt: map['created_at'] as String,
    );
  }

  // Copy with method for creating modified copies
  Material copyWith({
    int? id,
    int? categoryId,
    String? title,
    String? content,
    String? level,
    int? durationMinutes,
    int? orderIndex,
    int? isCompleted,
    String? createdAt,
  }) {
    return Material(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      content: content ?? this.content,
      level: level ?? this.level,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      orderIndex: orderIndex ?? this.orderIndex,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool get completed => isCompleted == 1;
}
