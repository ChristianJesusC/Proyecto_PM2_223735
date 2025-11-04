import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/book.dart';
import '../providers/book_provider.dart';

class AddBookScreen extends StatefulWidget {
  final int? bookId;

  const AddBookScreen({super.key, this.bookId});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _notesController = TextEditingController();
  
  BookStatus _selectedStatus = BookStatus.toRead;
  int _rating = 0;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBook();
  }

  Future<void> _loadBook() async {
    if (widget.bookId != null) {
      final book = await context.read<BookProvider>().getBook(widget.bookId!);
      if (book != null && mounted) {
        setState(() {
          _titleController.text = book.title;
          _authorController.text = book.author;
          _selectedStatus = book.status;
          _rating = book.rating ?? 0;
          _notesController.text = book.notes ?? '';
          _startDate = book.startDate;
          _endDate = book.endDate;
        });
      }
    }
    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: colors.surface,
        body: Center(
          child: CircularProgressIndicator(
            color: colors.primary,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        title: Text(widget.bookId == null ? 'Agregar libro' : 'Editar libro'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              style: TextStyle(color: colors.onSurface),
              decoration: InputDecoration(
                labelText: 'Título',
                labelStyle: TextStyle(color: colors.onSurfaceVariant),
                prefixIcon: Icon(Icons.book, color: colors.primary),
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'El título es requerido';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _authorController,
              style: TextStyle(color: colors.onSurface),
              decoration: InputDecoration(
                labelText: 'Autor',
                labelStyle: TextStyle(color: colors.onSurfaceVariant),
                prefixIcon: Icon(Icons.person, color: colors.primary),
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'El autor es requerido';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<BookStatus>(
              value: _selectedStatus,
              style: TextStyle(color: colors.onSurface),
              dropdownColor: colors.surfaceContainerHighest,
              decoration: InputDecoration(
                labelText: 'Estado',
                labelStyle: TextStyle(color: colors.onSurfaceVariant),
                prefixIcon: Icon(Icons.bookmark, color: colors.primary),
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: BookStatus.toRead,
                  child: Text('Por leer'),
                ),
                DropdownMenuItem(
                  value: BookStatus.reading,
                  child: Text('Leyendo'),
                ),
                DropdownMenuItem(
                  value: BookStatus.completed,
                  child: Text('Completado'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedStatus = value);
                }
              },
            ),
            const SizedBox(height: 16),
            Card(
              color: colors.secondaryContainer,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calificación',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return IconButton(
                          icon: Icon(
                            index < _rating ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                            size: 32,
                          ),
                          onPressed: () {
                            setState(() => _rating = index + 1);
                          },
                        );
                      }),
                    ),
                    if (_rating > 0)
                      Center(
                        child: TextButton(
                          onPressed: () => setState(() => _rating = 0),
                          child: Text(
                            'Limpiar calificación',
                            style: TextStyle(color: colors.onSecondaryContainer),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: colors.tertiaryContainer,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Fecha de inicio',
                      style: TextStyle(
                        color: colors.onTertiaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      _startDate != null
                          ? DateFormatter.format(_startDate!)
                          : 'No establecida',
                      style: TextStyle(color: colors.onTertiaryContainer),
                    ),
                    leading: Icon(Icons.calendar_today, color: colors.onTertiaryContainer),
                    onTap: () => _selectDate(context, true),
                    trailing: _startDate != null
                        ? IconButton(
                            icon: Icon(Icons.clear, color: colors.onTertiaryContainer),
                            onPressed: () => setState(() => _startDate = null),
                          )
                        : null,
                  ),
                  Divider(color: colors.onTertiaryContainer.withOpacity(0.2)),
                  ListTile(
                    title: Text(
                      'Fecha de finalización',
                      style: TextStyle(
                        color: colors.onTertiaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      _endDate != null
                          ? DateFormatter.format(_endDate!)
                          : 'No establecida',
                      style: TextStyle(color: colors.onTertiaryContainer),
                    ),
                    leading: Icon(Icons.event_available, color: colors.onTertiaryContainer),
                    onTap: () => _selectDate(context, false),
                    trailing: _endDate != null
                        ? IconButton(
                            icon: Icon(Icons.clear, color: colors.onTertiaryContainer),
                            onPressed: () => setState(() => _endDate = null),
                          )
                        : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              style: TextStyle(color: colors.onSurface),
              decoration: InputDecoration(
                labelText: 'Notas',
                labelStyle: TextStyle(color: colors.onSurfaceVariant),
                prefixIcon: Icon(Icons.notes, color: colors.primary),
                alignLabelWithHint: true,
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saveBook,
              style: FilledButton.styleFrom(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                widget.bookId == null ? 'Agregar libro' : 'Guardar cambios',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _saveBook() async {
    if (_formKey.currentState!.validate()) {
      final book = Book(
        id: widget.bookId,
        title: _titleController.text,
        author: _authorController.text,
        status: _selectedStatus,
        rating: _rating > 0 ? _rating : null,
        notes: _notesController.text.isEmpty ? null : _notesController.text,
        startDate: _startDate,
        endDate: _endDate,
      );

      if (widget.bookId == null) {
        await context.read<BookProvider>().addBook(book);
      } else {
        await context.read<BookProvider>().updateBook(book);
      }

      if (mounted) {
        context.pop();
      }
    }
  }
}