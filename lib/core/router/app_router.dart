import 'package:go_router/go_router.dart';
import '../../features/books/presentation/screens/book_list_screen.dart';
import '../../features/books/presentation/screens/book_detail_screen.dart';
import '../../features/books/presentation/screens/add_book_screen.dart';
import "./app_routes.dart";

class AppRouter {


  static final router = GoRouter(
    initialLocation: AppRoutes.homePath,
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.home,
        builder: (context, state) => const BookListScreen(),
      ),
      GoRoute(
        path: AppRoutes.bookDetailPath,
        name: AppRoutes.bookDetail,
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BookDetailScreen(bookId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.addBookPath,
        name: AppRoutes.addBook,
        builder: (context, state) => const AddBookScreen(),
      ),
      GoRoute(
        path: AppRoutes.editBookPath,
        name: AppRoutes.editBook,
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return AddBookScreen(bookId: id);
        },
      ),
    ],
  );
}