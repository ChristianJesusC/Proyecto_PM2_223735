import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/book.dart';
import '../providers/book_provider.dart';
import '../widgets/status_badge.dart';

class BookDetailScreen extends StatelessWidget {
  final int bookId;

  const BookDetailScreen({
    super.key,
    required this.bookId,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return FutureBuilder<Book?>(
      future: context.read<BookProvider>().getBook(bookId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: colors.surface,
            body: Center(
              child: CircularProgressIndicator(
                color: colors.primary,
              ),
            ),
          );
        }

        final book = snapshot.data;
        if (book == null) {
          return Scaffold(
            backgroundColor: colors.surface,
            appBar: AppBar(
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
            ),
            body: Center(
              child: Text(
                'Libro no encontrado',
                style: textTheme.titleMedium?.copyWith(
                  color: colors.error,
                ),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            title: const Text('Detalles del libro'),
            centerTitle: true,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.pushNamed(
                  AppRoutes.editBook,
                  pathParameters: {'id': book.id.toString()},
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => _showDeleteDialog(context, book),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: colors.secondaryContainer,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                book.title,
                                style: textTheme.headlineSmall?.copyWith(
                                  color: colors.onSecondaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            StatusBadge(status: book.status),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.person,
                              size: 20,
                              color: colors.onSecondaryContainer.withOpacity(0.7),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              book.author,
                              style: textTheme.titleMedium?.copyWith(
                                color: colors.onSecondaryContainer,
                              ),
                            ),
                          ],
                        ),
                        if (book.rating != null) ...[
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 24),
                              const SizedBox(width: 8),
                              Text(
                                '${book.rating}/5',
                                style: textTheme.titleMedium?.copyWith(
                                  color: colors.onSecondaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (book.startDate != null || book.endDate != null)
                  Card(
                    color: colors.tertiaryContainer,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fechas',
                            style: textTheme.titleMedium?.copyWith(
                              color: colors.onTertiaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (book.startDate != null)
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 18,
                                  color: colors.onTertiaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Inicio: ${DateFormatter.format(book.startDate!)}',
                                  style: TextStyle(
                                    color: colors.onTertiaryContainer,
                                  ),
                                ),
                              ],
                            ),
                          if (book.endDate != null) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.event_available,
                                  size: 18,
                                  color: colors.onTertiaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Fin: ${DateFormatter.format(book.endDate!)}',
                                  style: TextStyle(
                                    color: colors.onTertiaryContainer,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                if (book.notes != null && book.notes!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: colors.surfaceContainerHighest,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.notes,
                                color: colors.onSurface,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Notas',
                                style: textTheme.titleMedium?.copyWith(
                                  color: colors.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            book.notes!,
                            style: TextStyle(
                              color: colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, Book book) {
    final colors = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colors.surface,
        title: Text(
          'Eliminar libro',
          style: TextStyle(color: colors.onSurface),
        ),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${book.title}"?',
          style: TextStyle(color: colors.onSurface),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancelar',
              style: TextStyle(color: colors.primary),
            ),
          ),
          FilledButton(
            onPressed: () {
              context.read<BookProvider>().deleteBook(book.id!);
              Navigator.pop(context);
              context.goNamed(AppRoutes.home);
            },
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}