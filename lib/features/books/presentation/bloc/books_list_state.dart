import 'package:equatable/equatable.dart';
import '../../domain/entities/book_list_entity.dart';

abstract class BooksListState extends Equatable {
  const BooksListState();

  @override
  List<Object> get props => [];
}

class BooksListInitial extends BooksListState {
  const BooksListInitial();
}

class BooksListLoading extends BooksListState {
  const BooksListLoading();
}

class BooksListLoaded extends BooksListState {
  final List<BookListEntity> books;

  const BooksListLoaded(this.books);

  @override
  List<Object> get props => [books];
}

class BooksListError extends BooksListState {
  final String message;

  const BooksListError(this.message);

  @override
  List<Object> get props => [message];
}
