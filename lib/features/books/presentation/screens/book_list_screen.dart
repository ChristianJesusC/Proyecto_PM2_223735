import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/router/app_routes.dart';
import '../../domain/entities/book.dart';
import '../providers/book_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/status_filter_chip.dart';

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        title: const Text('Catálogo de Libros'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<BookProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: colors.primary,
              ),
            );
          }

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Filtrar por estado',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          StatusFilterChip(
                            label: 'Por leer',
                            status: BookStatus.toRead,
                            count: provider.statusCounts[BookStatus.toRead]!,
                            isSelected: provider.selectedFilter == BookStatus.toRead,
                            onSelected: () => provider.setFilter(BookStatus.toRead),
                          ),
                          const SizedBox(width: 8),
                          StatusFilterChip(
                            label: 'Leyendo',
                            status: BookStatus.reading,
                            count: provider.statusCounts[BookStatus.reading]!,
                            isSelected: provider.selectedFilter == BookStatus.reading,
                            onSelected: () => provider.setFilter(BookStatus.reading),
                          ),
                          const SizedBox(width: 8),
                          StatusFilterChip(
                            label: 'Leídos',
                            status: BookStatus.completed,
                            count: provider.statusCounts[BookStatus.completed]!,
                            isSelected: provider.selectedFilter == BookStatus.completed,
                            onSelected: () => provider.setFilter(BookStatus.completed),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: provider.filteredBooks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.book_outlined,
                              size: 80,
                              color: colors.outline,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No hay libros en esta categoría',
                              style: textTheme.titleMedium?.copyWith(
                                color: colors.outline,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: provider.filteredBooks.length,
                        itemBuilder: (context, index) {
                          final book = provider.filteredBooks[index];
                          return BookCard(
                            book: book,
                            onTap: () => context.pushNamed(
                              AppRoutes.bookDetail,
                              pathParameters: {'id': book.id.toString()},
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.pushNamed(AppRoutes.addBook),
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        icon: const Icon(Icons.add),
        label: const Text('Agregar libro'),
      ),
    );
  }
}