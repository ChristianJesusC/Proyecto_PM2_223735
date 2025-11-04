import '../entities/book.dart';
import '../repositories/book_repository.dart';

class GetBookByIdUseCase {
  final BookRepository repository;

  GetBookByIdUseCase(this.repository);

  Future<Book?> call(int id) async {
    return await repository.getBookById(id);
  }
}