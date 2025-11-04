import '../repositories/book_repository.dart';

class DeleteBookUseCase {
  final BookRepository repository;

  DeleteBookUseCase(this.repository);

  Future<void> call(int id) async {
    return await repository.deleteBook(id);
  }
}