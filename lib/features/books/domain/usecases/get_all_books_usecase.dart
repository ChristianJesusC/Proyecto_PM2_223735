import '../entities/book.dart';
import '../repositories/book_repository.dart';

class GetAllBooksUseCase {
  final BookRepository repository;

  GetAllBooksUseCase(this.repository);

  Future<List<Book>> call() async {
    return await repository.getAllBooks();
  }
}