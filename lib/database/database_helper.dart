import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category.dart';
import '../models/material.dart' as model;
import '../models/bookmark.dart';
import '../models/note.dart';
import '../models/progress.dart';
import 'seed_data.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('islamic_tarbiyah.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Create categories table
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        icon TEXT NOT NULL,
        order_index INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Create materials table
    await db.execute('''
      CREATE TABLE materials (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        level TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        order_index INTEGER NOT NULL,
        is_completed INTEGER DEFAULT 0,
        created_at TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
      )
    ''');

    // Create bookmarks table
    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        material_id INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (material_id) REFERENCES materials (id) ON DELETE CASCADE
      )
    ''');

    // Create notes table
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        material_id INTEGER NOT NULL,
        content TEXT NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (material_id) REFERENCES materials (id) ON DELETE CASCADE
      )
    ''');

    // Create progress table
    await db.execute('''
      CREATE TABLE progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        material_id INTEGER NOT NULL,
        completed_at TEXT NOT NULL,
        reading_time_seconds INTEGER NOT NULL,
        FOREIGN KEY (material_id) REFERENCES materials (id) ON DELETE CASCADE
      )
    ''');

    // Insert seed data
    await _insertSeedData(db);
  }

  Future<void> _insertSeedData(Database db) async {
    final seedData = SeedData();

    // Insert categories
    for (var category in seedData.categories) {
      await db.insert('categories', category.toMap());
    }

    // Insert materials
    for (var material in seedData.materials) {
      await db.insert('materials', material.toMap());
    }
  }

  // ========== CATEGORY OPERATIONS ==========

  Future<List<Category>> getAllCategories() async {
    final db = await database;
    final result = await db.query(
      'categories',
      orderBy: 'order_index ASC',
    );
    return result.map((map) => Category.fromMap(map)).toList();
  }

  Future<Category?> getCategoryById(int id) async {
    final db = await database;
    final result = await db.query(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isEmpty) return null;
    return Category.fromMap(result.first);
  }

  Future<int> insertCategory(Category category) async {
    final db = await database;
    return await db.insert('categories', category.toMap());
  }

  Future<int> updateCategory(Category category) async {
    final db = await database;
    return await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  Future<int> deleteCategory(int id) async {
    final db = await database;
    return await db.delete(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== MATERIAL OPERATIONS ==========

  Future<List<model.Material>> getAllMaterials() async {
    final db = await database;
    final result = await db.query(
      'materials',
      orderBy: 'order_index ASC',
    );
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<List<model.Material>> getMaterialsByCategory(int categoryId) async {
    final db = await database;
    final result = await db.query(
      'materials',
      where: 'category_id = ?',
      whereArgs: [categoryId],
      orderBy: 'order_index ASC',
    );
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<List<model.Material>> getMaterialsByLevel(String level) async {
    final db = await database;
    final result = await db.query(
      'materials',
      where: 'level = ?',
      whereArgs: [level],
      orderBy: 'order_index ASC',
    );
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<List<model.Material>> getCompletedMaterials() async {
    final db = await database;
    final result = await db.query(
      'materials',
      where: 'is_completed = ?',
      whereArgs: [1],
      orderBy: 'order_index ASC',
    );
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<model.Material?> getMaterialById(int id) async {
    final db = await database;
    final result = await db.query(
      'materials',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isEmpty) return null;
    return model.Material.fromMap(result.first);
  }

  Future<List<model.Material>> searchMaterials(String query) async {
    final db = await database;
    final result = await db.query(
      'materials',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'order_index ASC',
    );
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<int> insertMaterial(model.Material material) async {
    final db = await database;
    return await db.insert('materials', material.toMap());
  }

  Future<int> updateMaterial(model.Material material) async {
    final db = await database;
    return await db.update(
      'materials',
      material.toMap(),
      where: 'id = ?',
      whereArgs: [material.id],
    );
  }

  Future<int> deleteMaterial(int id) async {
    final db = await database;
    return await db.delete(
      'materials',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> toggleMaterialCompletion(int materialId, bool isCompleted) async {
    final db = await database;
    return await db.update(
      'materials',
      {'is_completed': isCompleted ? 1 : 0},
      where: 'id = ?',
      whereArgs: [materialId],
    );
  }

  // ========== BOOKMARK OPERATIONS ==========

  Future<List<Bookmark>> getAllBookmarks() async {
    final db = await database;
    final result = await db.query(
      'bookmarks',
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Bookmark.fromMap(map)).toList();
  }

  Future<Bookmark?> getBookmarkByMaterialId(int materialId) async {
    final db = await database;
    final result = await db.query(
      'bookmarks',
      where: 'material_id = ?',
      whereArgs: [materialId],
    );
    if (result.isEmpty) return null;
    return Bookmark.fromMap(result.first);
  }

  Future<bool> isBookmarked(int materialId) async {
    final bookmark = await getBookmarkByMaterialId(materialId);
    return bookmark != null;
  }

  Future<List<model.Material>> getBookmarkedMaterials() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT m.* FROM materials m
      INNER JOIN bookmarks b ON m.id = b.material_id
      ORDER BY b.created_at DESC
    ''');
    return result.map((map) => model.Material.fromMap(map)).toList();
  }

  Future<int> insertBookmark(Bookmark bookmark) async {
    final db = await database;
    return await db.insert('bookmarks', bookmark.toMap());
  }

  Future<int> deleteBookmark(int materialId) async {
    final db = await database;
    return await db.delete(
      'bookmarks',
      where: 'material_id = ?',
      whereArgs: [materialId],
    );
  }

  Future<void> toggleBookmark(int materialId, String createdAt) async {
    final isBookmarked = await this.isBookmarked(materialId);
    if (isBookmarked) {
      await deleteBookmark(materialId);
    } else {
      await insertBookmark(Bookmark(
        materialId: materialId,
        createdAt: createdAt,
      ));
    }
  }

  // ========== NOTE OPERATIONS ==========

  Future<List<Note>> getNotesByMaterialId(int materialId) async {
    final db = await database;
    final result = await db.query(
      'notes',
      where: 'material_id = ?',
      whereArgs: [materialId],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Note.fromMap(map)).toList();
  }

  Future<int> insertNote(Note note) async {
    final db = await database;
    return await db.insert('notes', note.toMap());
  }

  Future<int> updateNote(Note note) async {
    final db = await database;
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== PROGRESS OPERATIONS ==========

  Future<List<Progress>> getAllProgress() async {
    final db = await database;
    final result = await db.query(
      'progress',
      orderBy: 'completed_at DESC',
    );
    return result.map((map) => Progress.fromMap(map)).toList();
  }

  Future<Progress?> getProgressByMaterialId(int materialId) async {
    final db = await database;
    final result = await db.query(
      'progress',
      where: 'material_id = ?',
      whereArgs: [materialId],
    );
    if (result.isEmpty) return null;
    return Progress.fromMap(result.first);
  }

  Future<int> getTotalReadingTime() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(reading_time_seconds) as total FROM progress',
    );
    return (result.first['total'] as int?) ?? 0;
  }

  Future<int> insertProgress(Progress progress) async {
    final db = await database;
    return await db.insert('progress', progress.toMap());
  }

  Future<int> updateProgress(Progress progress) async {
    final db = await database;
    return await db.update(
      'progress',
      progress.toMap(),
      where: 'id = ?',
      whereArgs: [progress.id],
    );
  }

  // ========== STATISTICS ==========

  Future<Map<String, int>> getStatistics() async {
    final db = await database;

    final totalMaterials = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM materials'),
    ) ?? 0;

    final completedMaterials = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM materials WHERE is_completed = 1'),
    ) ?? 0;

    final totalReadingTime = await getTotalReadingTime();

    return {
      'totalMaterials': totalMaterials,
      'completedMaterials': completedMaterials,
      'totalReadingTime': totalReadingTime,
    };
  }

  Future<Map<int, double>> getCategoryProgress() async {
    final db = await database;
    final categories = await getAllCategories();
    final Map<int, double> progressMap = {};

    for (var category in categories) {
      final totalMaterials = Sqflite.firstIntValue(
        await db.rawQuery(
          'SELECT COUNT(*) FROM materials WHERE category_id = ?',
          [category.id],
        ),
      ) ?? 0;

      final completedMaterials = Sqflite.firstIntValue(
        await db.rawQuery(
          'SELECT COUNT(*) FROM materials WHERE category_id = ? AND is_completed = 1',
          [category.id],
        ),
      ) ?? 0;

      progressMap[category.id!] = totalMaterials > 0
          ? (completedMaterials / totalMaterials) * 100
          : 0.0;
    }

    return progressMap;
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
