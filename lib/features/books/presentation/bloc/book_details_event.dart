import 'package:equatable/equatable.dart';

abstract class BookDetailsEvent extends Equatable {
  const BookDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetBookDetailsEvent extends BookDetailsEvent {
  final int bookId;

  const GetBookDetailsEvent(this.bookId);

  @override
  List<Object> get props => [bookId];
}
