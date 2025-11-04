import '../entities/book.dart';
import '../repositories/book_repository.dart';

class AddBookUseCase {
  final BookRepository repository;

  AddBookUseCase(this.repository);

  Future<int> call(Book book) async {
    return await repository.addBook(book);
  }
}