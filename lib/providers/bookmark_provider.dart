import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/bookmark.dart';
import '../models/material.dart' as model;
import '../utils/helpers.dart';

class BookmarkProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<model.Material> _bookmarkedMaterials = [];
  Set<int> _bookmarkedIds = {};
  bool _isLoading = false;
  String? _error;

  List<model.Material> get bookmarkedMaterials => _bookmarkedMaterials;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Check if a material is bookmarked
  bool isBookmarked(int materialId) {
    return _bookmarkedIds.contains(materialId);
  }

  // Load all bookmarked materials
  Future<void> loadBookmarkedMaterials() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _bookmarkedMaterials = await _dbHelper.getBookmarkedMaterials();
      _bookmarkedIds = _bookmarkedMaterials
          .map((material) => material.id!)
          .toSet();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Toggle bookmark
  Future<void> toggleBookmark(int materialId) async {
    try {
      final isCurrentlyBookmarked = await _dbHelper.isBookmarked(materialId);

      if (isCurrentlyBookmarked) {
        await _dbHelper.deleteBookmark(materialId);
        _bookmarkedIds.remove(materialId);
      } else {
        final bookmark = Bookmark(
          materialId: materialId,
          createdAt: Helpers.getCurrentISOString(),
        );
        await _dbHelper.insertBookmark(bookmark);
        _bookmarkedIds.add(materialId);
      }

      await loadBookmarkedMaterials();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Add bookmark
  Future<void> addBookmark(int materialId) async {
    try {
      final bookmark = Bookmark(
        materialId: materialId,
        createdAt: Helpers.getCurrentISOString(),
      );
      await _dbHelper.insertBookmark(bookmark);
      _bookmarkedIds.add(materialId);
      await loadBookmarkedMaterials();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Remove bookmark
  Future<void> removeBookmark(int materialId) async {
    try {
      await _dbHelper.deleteBookmark(materialId);
      _bookmarkedIds.remove(materialId);
      await loadBookmarkedMaterials();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Get bookmark count
  int get bookmarkCount => _bookmarkedMaterials.length;

  // Refresh bookmarks
  Future<void> refresh() async {
    await loadBookmarkedMaterials();
  }
}
