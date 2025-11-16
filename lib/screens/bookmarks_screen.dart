import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/material_card.dart';
import '../utils/helpers.dart';
import 'material_detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Materi Tersimpan',
        showBackButton: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Provider.of<BookmarkProvider>(context, listen: false).refresh();
        },
        child: Consumer<BookmarkProvider>(
          builder: (context, bookmarkProvider, child) {
            if (bookmarkProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (bookmarkProvider.error != null) {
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
                      'Terjadi kesalahan: ${bookmarkProvider.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        bookmarkProvider.refresh();
                      },
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              );
            }

            final bookmarkedMaterials = bookmarkProvider.bookmarkedMaterials;

            if (bookmarkedMaterials.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bookmark_border,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Belum ada materi yang disimpan',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Simpan materi dengan menekan ikon bookmark',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: bookmarkedMaterials.length,
              itemBuilder: (context, index) {
                final material = bookmarkedMaterials[index];

                return MaterialCard(
                  material: material,
                  isBookmarked: true,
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
                  onBookmarkToggle: () async {
                    await bookmarkProvider.removeBookmark(material.id!);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            Helpers.getSuccessMessage('bookmark_removed'),
                          ),
                          duration: const Duration(seconds: 2),
                          action: SnackBarAction(
                            label: 'BATAL',
                            onPressed: () {
                              bookmarkProvider.addBookmark(material.id!);
                            },
                          ),
                        ),
                      );
                    }
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
