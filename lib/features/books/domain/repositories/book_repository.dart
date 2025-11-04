import '../entities/book.dart';

abstract class BookRepository {
  Future<List<Book>> getAllBooks();
  Future<Book?> getBookById(int id);
  Future<int> addBook(Book book);
  Future<void> updateBook(Book book);
  Future<void> deleteBook(int id);
  Future<List<Book>> getBooksByStatus(BookStatus status);
}