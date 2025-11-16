import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/material_provider.dart';
import '../providers/category_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/progress_indicator.dart' as custom;
import '../utils/helpers.dart';
import 'material_detail_screen.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    final materialProvider = Provider.of<MaterialProvider>(context, listen: false);
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);

    await Future.wait([
      materialProvider.loadStatistics(),
      materialProvider.loadAllMaterials(),
      categoryProvider.loadCategoryProgress(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Progres Belajar',
        showBackButton: false,
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Overall Progress
                const _OverallProgressSection(),

                const SizedBox(height: 24),

                // Statistics Cards
                const _StatisticsCardsSection(),

                const SizedBox(height: 24),

                // Category Progress
                const _CategoryProgressSection(),

                const SizedBox(height: 24),

                // Completed Materials
                const _CompletedMaterialsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OverallProgressSection extends StatelessWidget {
  const _OverallProgressSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialProvider>(
      builder: (context, materialProvider, child) {
        final stats = materialProvider.statistics;
        final totalMaterials = stats['totalMaterials'] ?? 0;
        final completedMaterials = stats['completedMaterials'] ?? 0;
        final percentage = Helpers.calculatePercentage(
          completedMaterials,
          totalMaterials,
        );

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  'Progres Keseluruhan',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 24),
                custom.CircularProgressIndicatorWidget(
                  percentage: percentage,
                  size: 160,
                  strokeWidth: 16,
                  centerText: '$completedMaterials/$totalMaterials Materi',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatisticsCardsSection extends StatelessWidget {
  const _StatisticsCardsSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialProvider>(
      builder: (context, materialProvider, child) {
        final stats = materialProvider.statistics;
        final totalMaterials = stats['totalMaterials'] ?? 0;
        final completedMaterials = stats['completedMaterials'] ?? 0;
        final totalReadingTime = stats['totalReadingTime'] ?? 0;
        final pendingMaterials = totalMaterials - completedMaterials;

        return Column(
          children: [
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
            Row(
              children: [
                Expanded(
                  child: custom.StatCard(
                    title: 'Belum Selesai',
                    value: '$pendingMaterials',
                    icon: Icons.pending,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: custom.StatCard(
                    title: 'Waktu Belajar',
                    value: Helpers.formatSeconds(totalReadingTime),
                    icon: Icons.access_time,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _CategoryProgressSection extends StatelessWidget {
  const _CategoryProgressSection();

  @override
  Widget build(BuildContext context) {
    return Consumer2<CategoryProvider, MaterialProvider>(
      builder: (context, categoryProvider, materialProvider, child) {
        if (categoryProvider.categories.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Progres Per Kategori',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...categoryProvider.categories.map((category) {
              final progress = categoryProvider.getProgressForCategory(category.id!);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: custom.LinearProgressCard(
                  title: category.name,
                  percentage: progress,
                  color: Theme.of(context).colorScheme.primary,
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

class _CompletedMaterialsSection extends StatelessWidget {
  const _CompletedMaterialsSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialProvider>(
      builder: (context, materialProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Materi yang Telah Diselesaikan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FutureBuilder(
              future: materialProvider.loadCompletedMaterials(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                }

                final completedMaterials = snapshot.data ?? [];

                if (completedMaterials.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 48,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Belum ada materi yang diselesaikan',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: completedMaterials.map((material) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.withOpacity(0.2),
                          child: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                        ),
                        title: Text(
                          material.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${material.level} • ${Helpers.formatReadingTime(material.durationMinutes)}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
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
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
