import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/books/data/datasources/book_local_datasource.dart';
import 'features/books/data/repositories/book_repository_impl.dart';
import 'features/books/domain/usecases/add_book_usecase.dart';
import 'features/books/domain/usecases/delete_book_usecase.dart';
import 'features/books/domain/usecases/get_all_books_usecase.dart';
import 'features/books/domain/usecases/get_book_by_id_usecase.dart';
import 'features/books/domain/usecases/update_book_usecase.dart';
import 'features/books/presentation/providers/book_provider.dart';
import 'myapp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final datasource = BookLocalDatasource();
  await datasource.init();
  final repository = BookRepositoryImpl(datasource);

  final getAllBooksUseCase = GetAllBooksUseCase(repository);
  final getBookByIdUseCase = GetBookByIdUseCase(repository);
  final addBookUseCase = AddBookUseCase(repository);
  final updateBookUseCase = UpdateBookUseCase(repository);
  final deleteBookUseCase = DeleteBookUseCase(repository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BookProvider(
            getAllBooksUseCase,
            getBookByIdUseCase,
            addBookUseCase,
            updateBookUseCase,
            deleteBookUseCase,
          )..loadBooks(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}