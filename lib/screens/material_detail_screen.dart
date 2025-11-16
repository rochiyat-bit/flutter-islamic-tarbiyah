import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import '../providers/material_provider.dart';
import '../providers/bookmark_provider.dart';
import '../providers/category_provider.dart';
import '../models/material.dart' as model;
import '../models/note.dart';
import '../widgets/custom_app_bar.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';
import 'dart:async';

class MaterialDetailScreen extends StatefulWidget {
  final int materialId;

  const MaterialDetailScreen({
    super.key,
    required this.materialId,
  });

  @override
  State<MaterialDetailScreen> createState() => _MaterialDetailScreenState();
}

class _MaterialDetailScreenState extends State<MaterialDetailScreen> {
  model.Material? _material;
  bool _isLoading = true;
  int _readingTimeSeconds = 0;
  Timer? _readingTimer;

  @override
  void initState() {
    super.initState();
    _loadMaterial();
    _startReadingTimer();
  }

  @override
  void dispose() {
    _readingTimer?.cancel();
    if (_readingTimeSeconds > 0 && _material != null) {
      // Save reading progress
      Provider.of<MaterialProvider>(context, listen: false)
          .saveReadingProgress(_material!.id!, _readingTimeSeconds);
    }
    super.dispose();
  }

  void _startReadingTimer() {
    _readingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _readingTimeSeconds++;
      });
    });
  }

  Future<void> _loadMaterial() async {
    setState(() => _isLoading = true);

    final materialProvider = Provider.of<MaterialProvider>(context, listen: false);
    final material = await materialProvider.getMaterialById(widget.materialId);

    if (material != null) {
      await materialProvider.loadNotes(widget.materialId);
    }

    setState(() {
      _material = material;
      _isLoading = false;
    });
  }

  Future<void> _toggleCompletion() async {
    if (_material == null) return;

    final newCompletionStatus = _material!.isCompleted != 1;

    await Provider.of<MaterialProvider>(context, listen: false)
        .toggleMaterialCompletion(_material!.id!, newCompletionStatus);

    await _loadMaterial();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newCompletionStatus
                ? Helpers.getSuccessMessage('material_completed')
                : Helpers.getSuccessMessage('material_uncompleted'),
          ),
        ),
      );
    }
  }

  void _showNotesDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _NotesBottomSheet(materialId: widget.materialId),
    );
  }

  void _shareMaterial() {
    if (_material == null) return;

    final shareText = '''${_material!.title}

${Helpers.extractPlainText(_material!.content)}

Dibagikan dari Islamic Tarbiyah App''';

    Clipboard.setData(ClipboardData(text: shareText));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Materi disalin ke clipboard'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_material == null) {
      return Scaffold(
        appBar: const CustomAppBar(title: 'Materi'),
        body: const Center(
          child: Text('Materi tidak ditemukan'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Materi'),
        actions: [
          Consumer<BookmarkProvider>(
            builder: (context, bookmarkProvider, child) {
              final isBookmarked = bookmarkProvider.isBookmarked(widget.materialId);

              return IconButton(
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                ),
                onPressed: () {
                  bookmarkProvider.toggleBookmark(widget.materialId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isBookmarked
                            ? Helpers.getSuccessMessage('bookmark_removed')
                            : Helpers.getSuccessMessage('bookmark_added'),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareMaterial,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Level Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: LevelColors.getColor(_material!.level),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _material!.level,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Title
                  Text(
                    _material!.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),

                  // Meta Info
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        Helpers.formatReadingTime(_material!.durationMinutes),
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.timer,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Waktu baca: ${Helpers.formatSeconds(_readingTimeSeconds)}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Markdown(
                data: _material!.content,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                styleSheet: MarkdownStyleSheet(
                  h1: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  h2: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  h3: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  p: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                      ),
                  blockquote: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[700],
                      ),
                  blockquoteDecoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border(
                      left: BorderSide(
                        color: Theme.of(context).colorScheme.primary,
                        width: 4,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Notes Section
            Consumer<MaterialProvider>(
              builder: (context, materialProvider, child) {
                final notes = materialProvider.notes;

                if (notes.isNotEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Catatan Saya (${notes.length})',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        ...notes.map((note) => _NoteCard(
                              note: note,
                              onDelete: () async {
                                await materialProvider.deleteNote(
                                  note.id!,
                                  widget.materialId,
                                );
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        Helpers.getSuccessMessage('note_deleted'),
                                      ),
                                    ),
                                  );
                                }
                              },
                            )),
                      ],
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),

            const SizedBox(height: 80), // Space for bottom buttons
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _showNotesDialog,
                icon: const Icon(Icons.note_add),
                label: const Text('Tambah Catatan'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _toggleCompletion,
                icon: Icon(
                  _material!.isCompleted == 1
                      ? Icons.check_circle
                      : Icons.check_circle_outline,
                ),
                label: Text(
                  _material!.isCompleted == 1 ? 'Selesai' : 'Tandai Selesai',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _material!.isCompleted == 1
                      ? Colors.green
                      : Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onDelete;

  const _NoteCard({
    required this.note,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    Helpers.formatRelativeTime(note.createdAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 20),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Hapus Catatan'),
                        content: const Text('Yakin ingin menghapus catatan ini?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Batal'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              onDelete();
                            },
                            child: const Text('Hapus'),
                          ),
                        ],
                      ),
                    );
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(note.content),
          ],
        ),
      ),
    );
  }
}

class _NotesBottomSheet extends StatefulWidget {
  final int materialId;

  const _NotesBottomSheet({
    required this.materialId,
  });

  @override
  State<_NotesBottomSheet> createState() => _NotesBottomSheetState();
}

class _NotesBottomSheetState extends State<_NotesBottomSheet> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    if (_noteController.text.trim().isEmpty) return;

    final note = Note(
      materialId: widget.materialId,
      content: _noteController.text.trim(),
      createdAt: Helpers.getCurrentISOString(),
      updatedAt: Helpers.getCurrentISOString(),
    );

    await Provider.of<MaterialProvider>(context, listen: false).addNote(note);

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(Helpers.getSuccessMessage('note_saved')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tambah Catatan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLines: 5,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Tulis catatan Anda...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _saveNote,
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
