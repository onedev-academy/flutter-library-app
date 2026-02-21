import 'package:equatable/equatable.dart';

abstract class BooksListEvent extends Equatable {
  const BooksListEvent();

  @override
  List<Object> get props => [];
}

class GetBooksEvent extends BooksListEvent {
  const GetBooksEvent();
}
