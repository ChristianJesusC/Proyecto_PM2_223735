import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';
import '../datasources/book_local_datasource.dart';
import '../models/book_model.dart';

class BookRepositoryImpl implements BookRepository {
  final BookLocalDatasource _datasource;

  BookRepositoryImpl(this._datasource);

  @override
  Future<List<Book>> getAllBooks() async {
    return await _datasource.getAllBooks();
  }

  @override
  Future<Book?> getBookById(int id) async {
    return await _datasource.getBookById(id);
  }

  @override
  Future<int> addBook(Book book) async {
    final model = BookModel.fromEntity(book);
    return await _datasource.insertBook(model);
  }

  @override
  Future<void> updateBook(Book book) async {
    final model = BookModel.fromEntity(book);
    await _datasource.updateBook(model);
  }

  @override
  Future<void> deleteBook(int id) async {
    await _datasource.deleteBook(id);
  }

  @override
  Future<List<Book>> getBooksByStatus(BookStatus status) async {
    return await _datasource.getBooksByStatus(status.index);
  }
}