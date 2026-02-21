import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/books/presentation/pages/books_list_page.dart';
import '../../features/books/presentation/pages/book_details_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'books-list',
        builder: (context, state) => const BooksListPage(),
      ),
      GoRoute(
        path: '/book-details/:id',
        name: 'book-details',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BookDetailsPage(bookId: id);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Text(
          'Page not found: ${state.uri}',
          style: const TextStyle(fontSize: 16),
        ),
      ),
    ),
  );
}
