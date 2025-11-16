import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/material.dart' as model;
import '../models/note.dart';
import '../models/progress.dart';
import '../utils/helpers.dart';

class MaterialProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<model.Material> _materials = [];
  List<model.Material> _filteredMaterials = [];
  List<Note> _notes = [];
  Map<String, int> _statistics = {};

  bool _isLoading = false;
  String? _error;
  String? _selectedLevel;
  int? _selectedCategoryId;

  List<model.Material> get materials => _filteredMaterials.isNotEmpty
      ? _filteredMaterials
      : _materials;
  List<Note> get notes => _notes;
  Map<String, int> get statistics => _statistics;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedLevel => _selectedLevel;
  int? get selectedCategoryId => _selectedCategoryId;

  // Load all materials
  Future<void> loadAllMaterials() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _materials = await _dbHelper.getAllMaterials();
      _filteredMaterials = [];
      _selectedLevel = null;
      _selectedCategoryId = null;
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load materials by category
  Future<void> loadMaterialsByCategory(int categoryId) async {
    _isLoading = true;
    _error = null;
    _selectedCategoryId = categoryId;
    notifyListeners();

    try {
      _materials = await _dbHelper.getMaterialsByCategory(categoryId);
      _applyFilters();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter by level
  void filterByLevel(String? level) {
    _selectedLevel = level;
    _applyFilters();
    notifyListeners();
  }

  // Apply filters
  void _applyFilters() {
    if (_selectedLevel == null) {
      _filteredMaterials = [];
    } else {
      _filteredMaterials = _materials
          .where((material) => material.level == _selectedLevel)
          .toList();
    }
  }

  // Clear filters
  void clearFilters() {
    _selectedLevel = null;
    _filteredMaterials = [];
    notifyListeners();
  }

  // Get material by ID
  Future<model.Material?> getMaterialById(int id) async {
    try {
      return await _dbHelper.getMaterialById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  // Search materials
  Future<List<model.Material>> searchMaterials(String query) async {
    try {
      return await _dbHelper.searchMaterials(query);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  // Toggle material completion
  Future<void> toggleMaterialCompletion(
    int materialId,
    bool isCompleted,
  ) async {
    try {
      await _dbHelper.toggleMaterialCompletion(materialId, isCompleted);

      // If completed, add to progress
      if (isCompleted) {
        final progress = Progress(
          materialId: materialId,
          completedAt: Helpers.getCurrentISOString(),
          readingTimeSeconds: 0, // Can be updated with actual reading time
        );
        await _dbHelper.insertProgress(progress);
      }

      await refresh();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Load completed materials
  Future<List<model.Material>> loadCompletedMaterials() async {
    try {
      return await _dbHelper.getCompletedMaterials();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  // Load statistics
  Future<void> loadStatistics() async {
    try {
      _statistics = await _dbHelper.getStatistics();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // ========== NOTE OPERATIONS ==========

  // Load notes for a material
  Future<void> loadNotes(int materialId) async {
    try {
      _notes = await _dbHelper.getNotesByMaterialId(materialId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Add note
  Future<void> addNote(Note note) async {
    try {
      await _dbHelper.insertNote(note);
      await loadNotes(note.materialId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Update note
  Future<void> updateNote(Note note) async {
    try {
      await _dbHelper.updateNote(note);
      await loadNotes(note.materialId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Delete note
  Future<void> deleteNote(int noteId, int materialId) async {
    try {
      await _dbHelper.deleteNote(noteId);
      await loadNotes(materialId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // ========== PROGRESS OPERATIONS ==========

  // Get total reading time
  Future<int> getTotalReadingTime() async {
    try {
      return await _dbHelper.getTotalReadingTime();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return 0;
    }
  }

  // Get all progress
  Future<List<Progress>> getAllProgress() async {
    try {
      return await _dbHelper.getAllProgress();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  // Save reading progress
  Future<void> saveReadingProgress(
    int materialId,
    int readingTimeSeconds,
  ) async {
    try {
      final existingProgress = await _dbHelper.getProgressByMaterialId(materialId);

      if (existingProgress != null) {
        final updatedProgress = existingProgress.copyWith(
          readingTimeSeconds: existingProgress.readingTimeSeconds + readingTimeSeconds,
        );
        await _dbHelper.updateProgress(updatedProgress);
      } else {
        final progress = Progress(
          materialId: materialId,
          completedAt: Helpers.getCurrentISOString(),
          readingTimeSeconds: readingTimeSeconds,
        );
        await _dbHelper.insertProgress(progress);
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Refresh data
  Future<void> refresh() async {
    if (_selectedCategoryId != null) {
      await loadMaterialsByCategory(_selectedCategoryId!);
    } else {
      await loadAllMaterials();
    }
    await loadStatistics();
  }
}
