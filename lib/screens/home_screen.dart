import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';
import '../providers/material_provider.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/category_card.dart';
import '../widgets/progress_indicator.dart' as custom;
import '../utils/helpers.dart';
import '../utils/constants.dart';
import 'category_list_screen.dart';
import 'material_list_screen.dart';
import 'bookmarks_screen.dart';
import 'progress_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const CategoryListScreen(),
    const BookmarksScreen(),
    const ProgressScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
    final materialProvider = Provider.of<MaterialProvider>(context, listen: false);
    final bookmarkProvider = Provider.of<BookmarkProvider>(context, listen: false);

    await Future.wait([
      categoryProvider.loadCategories(),
      materialProvider.loadAllMaterials(),
      materialProvider.loadStatistics(),
      bookmarkProvider.loadBookmarkedMaterials(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Kategori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Progres',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Islamic Tarbiyah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
          final materialProvider = Provider.of<MaterialProvider>(context, listen: false);
          final bookmarkProvider = Provider.of<BookmarkProvider>(context, listen: false);

          await Future.wait([
            categoryProvider.refresh(),
            materialProvider.refresh(),
            bookmarkProvider.refresh(),
          ]);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.primaryContainer,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Helpers.getGreeting(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Mari belajar Islam bersama',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              // Statistics Section
              const _StatisticsSection(),

              // Quick Categories Section
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kategori',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to categories tab
                        if (context.findAncestorStateOfType<_HomeScreenState>() != null) {
                          context.findAncestorStateOfType<_HomeScreenState>()!.setState(() {
                            context.findAncestorStateOfType<_HomeScreenState>()!._selectedIndex = 1;
                          });
                        }
                      },
                      child: const Text('Lihat Semua'),
                    ),
                  ],
                ),
              ),
              const _QuickCategoriesSection(),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatisticsSection extends StatelessWidget {
  const _StatisticsSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialProvider>(
      builder: (context, materialProvider, child) {
        final stats = materialProvider.statistics;
        final totalMaterials = stats['totalMaterials'] ?? 0;
        final completedMaterials = stats['completedMaterials'] ?? 0;
        final totalReadingTime = stats['totalReadingTime'] ?? 0;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Statistik Pembelajaran',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: custom.StatCard(
                      title: 'Total Materi',
                      value: '$totalMaterials',
                      icon: Icons.menu_book,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: custom.StatCard(
                      title: 'Selesai',
                      value: '$completedMaterials',
                      icon: Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              custom.StatCard(
                title: 'Waktu Belajar',
                value: Helpers.formatSeconds(totalReadingTime),
                icon: Icons.access_time,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickCategoriesSection extends StatelessWidget {
  const _QuickCategoriesSection();

  @override
  Widget build(BuildContext context) {
    return Consumer2<CategoryProvider, MaterialProvider>(
      builder: (context, categoryProvider, materialProvider, child) {
        if (categoryProvider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (categoryProvider.categories.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Text('Tidak ada kategori'),
            ),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: categoryProvider.categories.length > 4
              ? 4
              : categoryProvider.categories.length,
          itemBuilder: (context, index) {
            final category = categoryProvider.categories[index];
            final progress = categoryProvider.getProgressForCategory(category.id!);

            return FutureBuilder<int>(
              future: _getMaterialCount(context, category.id!),
              initialData: 0,
              builder: (context, snapshot) {
                final materialCount = snapshot.data ?? 0;

                return CategoryCard(
                  category: category,
                  materialCount: materialCount,
                  progressPercentage: progress,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MaterialListScreen(
                          category: category,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Future<int> _getMaterialCount(BuildContext context, int categoryId) async {
    final materials = await Provider.of<MaterialProvider>(
      context,
      listen: false,
    ).getMaterialById(categoryId);
    return 0; // This will be replaced by actual count from database
  }
}
