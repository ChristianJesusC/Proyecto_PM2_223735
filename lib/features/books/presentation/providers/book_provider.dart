import 'package:flutter/foundation.dart';
import '../../domain/entities/book.dart';
import '../../domain/usecases/add_book_usecase.dart';
import '../../domain/usecases/delete_book_usecase.dart';
import '../../domain/usecases/get_all_books_usecase.dart';
import '../../domain/usecases/get_book_by_id_usecase.dart';
import '../../domain/usecases/update_book_usecase.dart';

class BookProvider extends ChangeNotifier {
  final GetAllBooksUseCase _getAllBooksUseCase;
  final GetBookByIdUseCase _getBookByIdUseCase;
  final AddBookUseCase _addBookUseCase;
  final UpdateBookUseCase _updateBookUseCase;
  final DeleteBookUseCase _deleteBookUseCase;
  
  List<Book> _books = [];
  BookStatus _selectedFilter = BookStatus.toRead;
  bool _isLoading = false;

  BookProvider(
    this._getAllBooksUseCase,
    this._getBookByIdUseCase,
    this._addBookUseCase,
    this._updateBookUseCase,
    this._deleteBookUseCase,
  );

  List<Book> get books => _books;
  BookStatus get selectedFilter => _selectedFilter;
  bool get isLoading => _isLoading;

  List<Book> get filteredBooks {
    return _books.where((book) => book.status == _selectedFilter).toList();
  }

  Map<BookStatus, int> get statusCounts {
    return {
      BookStatus.toRead: _books.where((b) => b.status == BookStatus.toRead).length,
      BookStatus.reading: _books.where((b) => b.status == BookStatus.reading).length,
      BookStatus.completed: _books.where((b) => b.status == BookStatus.completed).length,
    };
  }

  void setFilter(BookStatus status) {
    _selectedFilter = status;
    notifyListeners();
  }

  Future<void> loadBooks() async {
    _isLoading = true;
    notifyListeners();
    
    _books = await _getAllBooksUseCase();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<Book?> getBook(int id) async {
    return await _getBookByIdUseCase(id);
  }

  Future<void> addBook(Book book) async {
    await _addBookUseCase(book);
    await loadBooks();
  }

  Future<void> updateBook(Book book) async {
    await _updateBookUseCase(book);
    await loadBooks();
  }

  Future<void> deleteBook(int id) async {
    await _deleteBookUseCase(id);
    await loadBooks();
  }
}