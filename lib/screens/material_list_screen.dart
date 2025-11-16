import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart' as model;
import '../providers/material_provider.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/material_card.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import 'material_detail_screen.dart';

class MaterialListScreen extends StatefulWidget {
  final model.Category category;

  const MaterialListScreen({
    super.key,
    required this.category,
  });

  @override
  State<MaterialListScreen> createState() => _MaterialListScreenState();
}

class _MaterialListScreenState extends State<MaterialListScreen> {
  String? _selectedLevel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMaterials();
    });
  }

  Future<void> _loadMaterials() async {
    final materialProvider = Provider.of<MaterialProvider>(context, listen: false);
    await materialProvider.loadMaterialsByCategory(widget.category.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.category.name,
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter berdasarkan tingkat:',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('Semua'),
                      selected: _selectedLevel == null,
                      onSelected: (selected) {
                        setState(() {
                          _selectedLevel = null;
                        });
                        Provider.of<MaterialProvider>(context, listen: false)
                            .filterByLevel(null);
                      },
                    ),
                    ...AppConstants.levels.map((level) {
                      return FilterChip(
                        label: Text(level),
                        selected: _selectedLevel == level,
                        selectedColor: LevelColors.getColor(level).withOpacity(0.3),
                        onSelected: (selected) {
                          setState(() {
                            _selectedLevel = selected ? level : null;
                          });
                          Provider.of<MaterialProvider>(context, listen: false)
                              .filterByLevel(selected ? level : null);
                        },
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),

          // Materials List
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await _loadMaterials();
              },
              child: Consumer2<MaterialProvider, BookmarkProvider>(
                builder: (context, materialProvider, bookmarkProvider, child) {
                  if (materialProvider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (materialProvider.error != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Terjadi kesalahan: ${materialProvider.error}',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadMaterials,
                            child: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    );
                  }

                  final materials = materialProvider.materials;

                  if (materials.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.article_outlined,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _selectedLevel != null
                                ? 'Tidak ada materi untuk tingkat $_selectedLevel'
                                : 'Belum ada materi',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: materials.length,
                    itemBuilder: (context, index) {
                      final material = materials[index];
                      final isBookmarked = bookmarkProvider.isBookmarked(material.id!);

                      return MaterialCard(
                        material: material,
                        isBookmarked: isBookmarked,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MaterialDetailScreen(
                                materialId: material.id!,
                              ),
                            ),
                          );
                        },
                        onBookmarkToggle: () {
                          bookmarkProvider.toggleBookmark(material.id!);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isBookmarked
                                    ? Helpers.getSuccessMessage('bookmark_removed')
                                    : Helpers.getSuccessMessage('bookmark_added'),
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
