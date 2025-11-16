class Category {
  final int? id;
  final String name;
  final String icon;
  final int orderIndex;
  final String createdAt;

  Category({
    this.id,
    required this.name,
    required this.icon,
    required this.orderIndex,
    required this.createdAt,
  });

  // Convert Category object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'order_index': orderIndex,
      'created_at': createdAt,
    };
  }

  // Create Category object from Map
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as int?,
      name: map['name'] as String,
      icon: map['icon'] as String,
      orderIndex: map['order_index'] as int,
      createdAt: map['created_at'] as String,
    );
  }

  // Copy with method for creating modified copies
  Category copyWith({
    int? id,
    String? name,
    String? icon,
    int? orderIndex,
    String? createdAt,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      orderIndex: orderIndex ?? this.orderIndex,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
